terraform {
  required_version = ">= 1.6.0"
  required_providers { aws = { source = "hashicorp/aws" version = "~> 5.0" } }
}

provider "aws" { region = var.aws_region }

module "vpc" {
  source = "./modules/vpc"
  project_name = var.project_name
  vpc_cidr = var.vpc_cidr
  availability_zone = var.availability_zone
  public_subnet_cidr = var.public_subnet_cidr
}

module "security_group" {
  source = "./modules/security_group"
  project_name = var.project_name
  vpc_id = module.vpc.vpc_id
  ssh_allowed_cidr = var.ssh_allowed_cidr
}

module "ec2" {
  source = "./modules/ec2"
  project_name = var.project_name
  ami_id = var.ami_id
  instance_type = var.instance_type
  subnet_id = module.vpc.public_subnet_id
  security_group_id = module.security_group.security_group_id
  key_name = var.key_name
}

module "s3" {
  source = "./modules/s3"
  project_name = var.project_name
  bucket_prefix = var.bucket_prefix
}

# Preserve existing Terraform state when moving from the original monolithic main.tf.
moved { from = aws_vpc.demo_vpc to = module.vpc.aws_vpc.this }
moved { from = aws_subnet.demo_subnet to = module.vpc.aws_subnet.public }
moved { from = aws_internet_gateway.demo_igw to = module.vpc.aws_internet_gateway.this }
moved { from = aws_route_table.demo_RT to = module.vpc.aws_route_table.public }
moved { from = aws_route_table_association.demo_association to = module.vpc.aws_route_table_association.public }
moved { from = aws_security_group.demo_sg to = module.security_group.aws_security_group.this }
moved { from = aws_instance.demo_instance to = module.ec2.aws_instance.this }
moved { from = aws_s3_bucket.demo_bucket to = module.s3.aws_s3_bucket.this }
