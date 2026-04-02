# ──────────────────────────────────────────────
# Variant 10 — Marushkevych Roman
# ──────────────────────────────────────────────

# General
aws_region   = "eu-central-1"
project_name = "lab3"
environment  = "dev"
owner        = "marushkevych-roman"
variant_num  = "10"

# Networking (Variant 10)
vpc_cidr      = "10.10.0.0/16"
subnet_a_cidr = "10.10.10.0/24"
subnet_b_cidr = "10.10.20.0/24"
az_a          = "eu-central-1a"
az_b          = "eu-central-1b"

# Compute
instance_type    = "t3.micro"
key_pair_name    = "marushkevych-roman-key"
ssh_allowed_cidr = "0.0.0.0/0"

# Apache / web service (Variant 10)
web_port    = 8008
server_name = "var10.local"
doc_root    = "/var/www/site_10"
