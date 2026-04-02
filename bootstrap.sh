#!/usr/bin/env bash
# ==============================================================
# bootstrap.sh — Cloud-init user-data script
# Executed once on first boot by cloud-init (as root).
# Variables are substituted by Terraform's templatefile().
# ==============================================================

set -euo pipefail

# ── Rendered variables (injected by Terraform templatefile) ──
WEB_PORT="${web_port}"
SERVER_NAME="${server_name}"
DOC_ROOT="${doc_root}"
OWNER="${owner}"
VARIANT="${variant_num}"

# ── System update & Apache installation ──
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y apache2

# ── Stop Apache before reconfiguring ──
systemctl stop apache2

# ── Create DocumentRoot and index page ──
mkdir -p "$DOC_ROOT"

cat > "$DOC_ROOT/index.html" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Lab 3 — Variant $VARIANT</title>
  <style>
    body { font-family: monospace; background: #0d1117; color: #c9d1d9;
           display: flex; justify-content: center; align-items: center;
           height: 100vh; margin: 0; }
    .card { background: #161b22; border: 1px solid #30363d; border-radius: 8px;
            padding: 2rem 3rem; text-align: center; }
    h1   { color: #58a6ff; margin-bottom: 0.5rem; }
    p    { color: #8b949e; }
    code { color: #79c0ff; }
  </style>
</head>
<body>
  <div class="card">
    <h1>&#x2705; Terraform Lab 3</h1>
    <p>Owner: <code>$OWNER</code></p>
    <p>Variant: <code>$VARIANT</code></p>
    <p>ServerName: <code>$SERVER_NAME</code></p>
    <p>DocumentRoot: <code>$DOC_ROOT</code></p>
    <p>Port: <code>$WEB_PORT</code></p>
  </div>
</body>
</html>
EOF

# ── Fix ownership for the Apache system user ──
chown -R www-data:www-data "$DOC_ROOT"
chmod -R 755 "$DOC_ROOT"

# ── Configure Apache to listen on the custom port ──
# Replace or append the Listen directive
if grep -q "^Listen " /etc/apache2/ports.conf; then
  sed -i "s/^Listen .*/Listen $WEB_PORT/" /etc/apache2/ports.conf
else
  echo "Listen $WEB_PORT" >> /etc/apache2/ports.conf
fi

# Remove the default 80 Listen line to avoid conflicts on this instance
sed -i '/^Listen 80$/d' /etc/apache2/ports.conf

# ── Virtual Host configuration ──
cat > /etc/apache2/sites-available/lab3.conf <<VHOST
<VirtualHost *:$WEB_PORT>
    ServerName   $SERVER_NAME
    DocumentRoot $DOC_ROOT

    <Directory "$DOC_ROOT">
        Options Indexes FollowSymLinks
        AllowOverride None
        Require all granted
    </Directory>

    ErrorLog  /var/log/apache2/lab3_error.log
    CustomLog /var/log/apache2/lab3_access.log combined
</VirtualHost>
VHOST

# ── Modify global Apache config to prevent 403 Forbidden ──
# Allow access to directories served outside /var/www/html
cat >> /etc/apache2/apache2.conf <<'GLOBALCFG'

# Lab3: allow serving from custom DocumentRoot
<Directory />
    Options FollowSymLinks
    AllowOverride None
    Require all denied
</Directory>
GLOBALCFG

# ── Enable the new site, disable the default ──
a2dissite 000-default.conf || true
a2ensite  lab3.conf

# ── Enable required modules ──
a2enmod rewrite || true

# ── Activate changes and (re)start Apache ──
systemctl enable apache2
systemctl restart apache2
