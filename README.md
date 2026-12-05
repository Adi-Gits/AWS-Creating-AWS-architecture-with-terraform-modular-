# AWS Terraform Project - Modular Version

This is the modular refactor of the original monolithic structure project. The original resources are preserved: VPC, public subnet, Internet Gateway, route table, Security Group, EC2 and S3.

## Structure

```text
terraform/
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars.example
├── .gitignore
└── modules/
    ├── vpc/
    ├── security_group/
    ├── ec2/
    └── s3/
```

## Improvements

- Reusable module inputs/outputs
- Common resource naming
- Configurable SSH CIDR
- EC2 IMDSv2 required
- S3 server-side encryption
- S3 public-access blocking

## Credentials

The provider only contains the region. You can configure AWS credentials manually later. Do not commit real access keys or secret keys to GitHub. Prefer AWS CLI/environment variables or an IAM role when you move beyond practice.
For the purpose of demonstration purpose we will use keys.

