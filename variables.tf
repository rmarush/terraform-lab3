# ──────────────────────────────────────────────
# General / metadata
# ──────────────────────────────────────────────
variable "aws_region" {
  description = "AWS region where all resources will be provisioned."
  type        = string
  default     = "eu-central-1"
}

variable "project_name" {
  description = "Short name used as a prefix for resource naming and tagging."
  type        = string
  default     = "lab3"
}

variable "environment" {
  description = "Deployment environment (dev / staging / prod)."
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Full name of the resource owner (surname + name)."
  type        = string
}

variable "variant_num" {
  description = "Lab variant number (two-digit string, e.g. \"10\")."
  type        = string
  default     = "10"
}

# ──────────────────────────────────────────────
# Networking
# ──────────────────────────────────────────────
variable "vpc_cidr" {
  description = "CIDR block for the Virtual Private Cloud."
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_a_cidr" {
  description = "CIDR for the public subnet in eu-central-1a."
  type        = string
  default     = "10.10.10.0/24"
}

variable "subnet_b_cidr" {
  description = "CIDR for the public subnet in eu-central-1b."
  type        = string
  default     = "10.10.20.0/24"
}

variable "az_a" {
  description = "Availability Zone for Subnet A."
  type        = string
  default     = "eu-central-1a"
}

variable "az_b" {
  description = "Availability Zone for Subnet B."
  type        = string
  default     = "eu-central-1b"
}

# ──────────────────────────────────────────────
# Compute
# ──────────────────────────────────────────────
variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "Name of an existing EC2 Key Pair used for SSH access."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "CIDR allowed to connect on port 22 (SSH). Restrict to your IP in production."
  type        = string
  default     = "0.0.0.0/0"
}

# ──────────────────────────────────────────────
# Apache / web service
# ──────────────────────────────────────────────
variable "web_port" {
  description = "Custom TCP port that Apache will listen on."
  type        = number
  default     = 8008
}

variable "server_name" {
  description = "Apache ServerName directive value."
  type        = string
  default     = "var10.local"
}

variable "doc_root" {
  description = "Absolute path used as Apache DocumentRoot."
  type        = string
  default     = "/var/www/site_10"
}
