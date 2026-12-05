# AWS Terraform Project - Modular Version

This is the modular refactor of the original practice project. The original resources are preserved: VPC, public subnet, Internet Gateway, route table, Security Group, EC2 and S3.

## Structure

```text
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── versions.tf
├── terraform.tfvars.example
├── .gitignore
└── modules/
    ├── vpc/
    ├── security_group/
    ├── ec2/
    └── s3/
```

## Why not EKS/RDS/IAM modules?

The supplied `main.tf` does not create EKS, RDS or IAM resources. Adding empty modules just to match the screenshot would make the project look more complex without adding functionality. When those resources are actually added later, create `modules/eks`, `modules/rds`, and `modules/iam` then.

## Improvements

- Reusable module inputs/outputs
- Common resource naming
- Configurable SSH CIDR
- EC2 IMDSv2 required
- Encrypted EC2 root volume
- S3 versioning
- S3 server-side encryption
- S3 public-access blocking
- Terraform `moved` blocks so an existing state can be migrated from the monolithic addresses to module addresses
- Version constraints

## Credentials

The provider only contains the region. You can configure AWS credentials manually later. Do not commit real access keys or secret keys to GitHub. Prefer AWS CLI/environment variables or an IAM role when you move beyond practice.

## Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
terraform destroy
```

Copy `terraform.tfvars.example` to `terraform.tfvars` and adjust values. The AMI from the original project is region-specific.

## Existing project migration

If the original monolithic configuration has already been applied, the included `moved` blocks tell Terraform that addresses such as `aws_vpc.demo_vpc` are now under `module.vpc`, avoiding unnecessary recreation during the refactor. Run `terraform plan` and verify the plan before applying.
