# Terraform AWS Infrastructure Deployment

## Challenge Overview

This challenge demonstrates the use of **Terraform** to provision and manage cloud infrastructure on **Amazon Web Services (AWS)** using Infrastructure as Code (IaC).

The main objective is to automate AWS resource provisioning through Terraform configurations while implementing a **Remote Backend using Amazon S3** to store and manage the Terraform state file (`terraform.tfstate`) remotely.

## Objectives

- Provision AWS infrastructure using Terraform.
- Automate resource creation and management through Infrastructure as Code.
- Configure an Amazon S3 remote backend to store the Terraform state file.
- Enable state versioning and encryption for better security and recovery.
- Organize Terraform configurations into reusable and maintainable files.

## Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure provider |
| Amazon VPC | Virtual Private Cloud and networking |
| Amazon S3 | Object storage and remote Terraform state |

| AWS CLI | AWS account authentication and management |

## AWS Infrastructure

The challenge aims to provision the following AWS resources:

- **VPC:** Creates an isolated virtual network.
- **Public Subnets:** Provide network connectivity for public-facing resources.
- **Private Subnets:** Host resources that should not be directly exposed to the Internet.
- **Internet Gateway:** Enables Internet connectivity for public subnets.
- **Amazon S3:** Stores application objects and Terraform state remotely.


## Remote Backend Configuration

Terraform uses a remote backend based on Amazon S3 to store the infrastructure state file instead of keeping it exclusively on the local machine.

The backend configuration includes:

- **S3 Bucket:** Stores the Terraform state file.
- **State Key:** Defines the location of the state file inside the bucket.
- **AWS Region:** `us-east-1`.
- **Encryption:** Protects the state file at rest.
- **Versioning:** Keeps previous versions of the state file.
- **State Locking:** Uses S3 native locking with `use_lockfile = true` to prevent concurrent state modifications.

Example configuration:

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
│   └── vpc/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── provider.tf
│       └── .terraform.lock.hcl
│
│
├── .gitignore
└── README.md
```

## Deployment Steps

### 1. Configure AWS Credentials

Authenticate using AWS CLI and the temporary credentials provided by AWS Academy Learner Lab.

```bash
aws sts get-caller-identity
```

### 2. Create the Remote Backend Bucket

```bash
cd backend
terraform init
terraform validate
terraform plan
terraform apply
```

### 3. Initialize the Infrastructure

```bash
cd ../vpc
terraform init -migrate-state
```

### 4. Review and Deploy Infrastructure

```bash
terraform validate
terraform plan
terraform apply
```

### 5. Verify Deployment

```bash
terraform state list
terraform output
```

## Security Considerations

- S3 public access is blocked.
- Server-side encryption is enabled for the remote state bucket.
- S3 versioning is enabled to support state recovery.
- AWS credentials are managed separately and are not committed to GitHub.
- Terraform state files and sensitive local configuration files are excluded from version control.

## Learning Outcomes

Through this challenge, we gained practical experience with:

- Terraform configuration and AWS provider management.
- Infrastructure provisioning using Infrastructure as Code.
- AWS networking and cloud resource management.
- Remote Terraform state management using Amazon S3.
- State migration from local storage to a remote backend.
- Terraform workflow: `init`, `validate`, `plan`, and `apply`.

---

**Project:** Terraform AWS Infrastructure Challenge  
**Cloud Provider:** Amazon Web Services  
**Region:** `us-east-1`  
**Documentation:** https://developer.hashicorp.com/terraform/docs
**Infrastructure as Code:** Terraform