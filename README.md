# Terraform Lab 3 — AWS Infrastructure (Variant 10)

**Owner:** Marushkevych Roman  
**Variant:** 10  
**Cloud provider:** AWS (eu-central-1)

---

## Overview

Deploys a VPC with two public subnets, an Internet Gateway, routing, a Security Group, and an EC2 instance running **Ubuntu 24.04 LTS** with **Apache2** configured on port **8008** via a cloud-init bootstrap script.

---

## Prerequisites

| Tool | Minimum version |
|------|----------------|
| [Terraform](https://developer.hashicorp.com/terraform/downloads) | 1.6.0 |
| [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) | 2.x |
| AWS account with IAM credentials configured | — |

### Configure AWS credentials

```bash
aws configure
# AWS Access Key ID:     <your-key-id>
# AWS Secret Access Key: <your-secret>
# Default region:        eu-central-1
# Default output format: json
```

### Create the S3 state bucket (one-time, via AWS CLI)

```bash
# 1. Create bucket
aws s3api create-bucket \
  --bucket tf-state-lab3-marushkevych-roman-10 \
  --region eu-central-1 \
  --create-bucket-configuration LocationConstraint=eu-central-1

# 2. Enable versioning
aws s3api put-bucket-versioning \
  --bucket tf-state-lab3-marushkevych-roman-10 \
  --versioning-configuration Status=Enabled

# 3. Enable server-side encryption (SSE-S3)
aws s3api put-bucket-encryption \
  --bucket tf-state-lab3-marushkevych-roman-10 \
  --server-side-encryption-configuration '{
    "Rules": [{
      "ApplyServerSideEncryptionByDefault": {
        "SSEAlgorithm": "AES256"
      }
    }]
  }'

# 4. Block all public access
aws s3api put-public-access-block \
  --bucket tf-state-lab3-marushkevych-roman-10 \
  --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"
```

---

## Usage

### Initialize

Downloads the AWS provider plugin and configures the S3 remote backend.

```bash
terraform init
```

### Validate & format

```bash
terraform fmt
terraform validate
```

### Plan

Preview all changes that will be made to the infrastructure.

```bash
terraform plan
```

### Apply

Create / update the infrastructure.

```bash
terraform apply
```

After a successful apply Terraform prints the `website_url` output — open it in a browser to confirm the Apache page is live.

### Destroy

Remove **all** resources created by this configuration (avoids unexpected AWS charges).

```bash
terraform destroy
```

---

## File structure

```
.
├── providers.tf       # AWS provider & Terraform version constraints
├── backend.tf         # Remote S3 state backend
├── variables.tf       # Input variable declarations
├── terraform.tfvars   # Variable values for Variant 10 (excluded from git)
├── main.tf            # VPC, subnets, IGW, SG, AMI lookup, EC2 instance
├── outputs.tf         # Exported values (IP, URL, AMI name, …)
├── bootstrap.sh       # Cloud-init script: installs & configures Apache2
├── .gitignore
└── README.md
```

---

> **Security note:** `terraform.tfvars` is listed in `.gitignore` and must never be committed to a public repository, as it may contain sensitive identifiers.
