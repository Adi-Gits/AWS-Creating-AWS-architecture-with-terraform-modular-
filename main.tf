terraform {
  required_version = ">= 1.6.0"
  required_providers { 
   aws = { 
     source = "hashicorp/aws" 
     version = "~> 5.0" 
  }
 }
}

provider "aws" { 
  region = var.aws_region 
  access_key = ""
  secret_key = ""
}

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
