# Terraform AWS Infrastructure Deployment

## Challenge Overview

This challenge demonstrates the use of Terraform to provision and manage cloud infrastructure on Amazon Web Services (AWS) using Infrastructure as Code (IaC).

The main objective is to automate AWS resource provisioning through Terraform configurations while implementing a Remote Backend using Amazon S3 to store and manage the Terraform state file (`terraform.tfstate`) remotely.

---

## Objectives

- Provision AWS infrastructure using Terraform.
- Automate resource creation and management through Infrastructure as Code.
- Configure an Amazon S3 remote backend to store the Terraform state file.
- Enable state versioning and encryption for better security and recovery.
- Organize Terraform configurations into reusable and maintainable files.

---

## Technologies Used

| Technology | Purpose |
|------------|---------|
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure provider |
| Amazon VPC | Virtual Private Cloud and networking |
| Amazon S3 | Object storage and remote Terraform state |
| AWS CLI | AWS account authentication and management |

---

## AWS Infrastructure

The challenge aims to provision the following AWS resources:

- **VPC**: Creates an isolated virtual network.
- **Public Subnets**: Provide network connectivity for public-facing resources.
- **Private Subnets**: Host resources that should not be directly exposed to the Internet.
- **Internet Gateway**: Enables Internet connectivity for public subnets.
- **Amazon S3**: Provides object storage and supports remote Terraform state management.
- **Amazon S3 Bucket:** Manages the security configurations of an existing S3 bucket using Terraform, including:
  - Bucket Versioning to preserve previous object versions.
  - Server-Side Encryption (SSE-S3) using AES256.
  - Public Access Block to prevent public access.
  - Terraform outputs to retrieve the bucket name, ARN, and AWS region.
- **Security Group**: A virtual firewall that allows SSH (port 22) only from the administrator's IP address and HTTPS traffic (port 443) for outbound connections.

---

## S3 Bucket Configuration

The S3 bucket is configured using Terraform to improve data protection and security.

| Configuration | Value |
|--------------|--------|
| Bucket Name | `terraform-g4-nouha-2026` |
| AWS Region | `us-east-1` |
| Versioning | Enabled |
| Server-Side Encryption | AES256 |
| Public Access | Blocked |

### S3 Security Features

- **Bucket Versioning:** Preserves previous versions of objects to support recovery.
- **Server-Side Encryption:** Uses SSE-S3 with AES256 to encrypt objects at rest.
- **Public Access Block:** Enables all four public access restrictions to prevent public exposure.

Terraform manages these three configurations through separate AWS resources.

---

## Remote Backend Configuration

Terraform uses a remote backend based on Amazon S3 to store the infrastructure state file instead of keeping it exclusively on the local machine.

The backend configuration includes:

- S3 Bucket: Stores the Terraform state file.
- State Key: Defines the location of the state file inside the bucket.
- AWS Region: us-east-1.
- Encryption: Protects the state file at rest.
- Versioning: Keeps previous versions of the state file.
- State Locking: Uses S3 native locking with `use_lockfile = true` to prevent concurrent state modifications.

### Example Configuration

```hcl
terraform {
  backend "s3" {
    bucket       = "YOUR-TERRAFORM-STATE-BUCKET"
    key          = "vpc/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
```

---

## Challenge Structure

```text
terraform-aws-challenge/
│
├── backend/
│   ├── main.tf
│   └── outputs.tf
│
├── infrastruture/
│   ├── s3/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   └── .terraform.lock.hcl
│   │
│   ├── security-group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   ├── provider.tf
│   │   └── .terraform.lock.hcl
│   │
│   └── vpc/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── provider.tf
│       └── .terraform.lock.hcl
│
├── .gitignore
└── README.md
```

---

## Deployment Steps

### 1. Configure AWS Credentials

Authenticate using AWS CLI and the temporary credentials provided by AWS Academy Learner Lab.

Verify the AWS identity:

```bash
aws sts get-caller-identity
```

### 2. Create the Remote Backend Bucket

```bash
cd backend

terraform init
terraform fmt
terraform validate

terraform plan
terraform apply
```

### 3. Initialize the VPC Infrastructure

```bash
cd infrastruture/vpc

terraform init -migrate-state
```

### 4. Review and Deploy the VPC Infrastructure

```bash
terraform validate

terraform plan

terraform apply
```

### 5. Configure the S3 Bucket (Individual Contribution)

The S3 bucket was created in AWS, and its security configurations are managed through Terraform. The three configurations were imported into Terraform State to ensure that Terraform tracks the existing AWS resources.

```bash
cd infrastruture/s3

terraform init
terraform fmt
terraform validate
```

Import the existing S3 configurations into Terraform State (one-time operation):
```bash
terraform import -var="bucket_name=terraform-g4-nouha-2026" aws_s3_bucket_versioning.versioning terraform-g4-nouha-2026

terraform import -var="bucket_name=terraform-g4-nouha-2026" aws_s3_bucket_server_side_encryption_configuration.encryption terraform-g4-nouha-2026

terraform import -var="bucket_name=terraform-g4-nouha-2026" aws_s3_bucket_public_access_block.public_access terraform-g4-nouha-2026
```

Review the Terraform-managed resources:

```bash
terraform state list

terraform plan -refresh=false -var="bucket_name=terraform-g4-nouha-2026"
```

Expected result:

```text
No changes. Your infrastructure matches the configuration.
```

### 6. Deploy the Security Group

| Rule | Protocol | Port | Source / Destination |
|-------|-----------|------|----------------------|
| Inbound SSH | TCP | 22 | `admin_cidr` (administrator's public IP /32) |
| Outbound HTTPS | TCP | 443 | `0.0.0.0/0` |

The administrator's IP address is defined in the `terraform.tfvars` file:

```hcl
admin_cidr = "x.x.x.x/32"
```

```bash
cd infrastruture/security-group

terraform init
terraform fmt
terraform validate

terraform plan
terraform apply

terraform output takwa_security_group_id
```

### 7. Verify Deployment

Check Terraform-managed resources:

```bash
terraform state list

terraform output
```

Verify the S3 bucket:

```bash
aws s3api head-bucket --bucket terraform-g4-nouha-2026
```

Verify bucket versioning:

```bash
aws s3api get-bucket-versioning --bucket terraform-g4-nouha-2026
```

Verify server-side encryption:

```bash
aws s3api get-bucket-encryption --bucket terraform-g4-nouha-2026
```

Verify public access restrictions:

```bash
aws s3api get-public-access-block --bucket terraform-g4-nouha-2026
```

---

## Security Considerations

- S3 public access is blocked.
- Server-side encryption (SSE-S3) using AES256 is enabled.
- S3 versioning is enabled to support object recovery.
- AWS credentials are managed separately and are not committed to GitHub.
- Terraform state files and sensitive local files are excluded from version control.
- Remote state locking helps prevent concurrent state modifications.

---

## Learning Outcomes

Through this challenge, we gained practical experience with:

- Terraform configuration and AWS provider management.
- Infrastructure provisioning using Infrastructure as Code.
- AWS networking and cloud resource management.
- S3 bucket security configuration using versioning, AES256 encryption, and public access restrictions.
- Importing existing AWS resources into Terraform State.
- Public access restriction and security best practices.
- Remote Terraform state management using Amazon S3.
- Terraform workflow: `init`, `validate`, `plan`, and `apply`.
- Team collaboration using GitHub.

---

## Project Information

- **Project:** Terraform AWS Infrastructure Challenge
- **Cloud Provider:** Amazon Web Services (AWS)
- **Region:** us-east-1
- **Infrastructure as Code:** Terraform
- **Documentation:** https://developer.hashicorp.com/terraform/docs