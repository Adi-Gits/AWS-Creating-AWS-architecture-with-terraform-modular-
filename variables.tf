variable "aws_region" {
  type = string 
  default = "eu-north-1"
}

variable "project_name" {
  type = string
  default = "terraform-demo"
}

variable "vpc_cidr" { 
  type = string 
  default = "10.0.0.0/16" 
}

variable "public_subnet_cidr" { 
  type = string 
  default = "10.0.1.0/24" 
}

variable "availability_zone" { 
  type = string 
  default = "eu-north-1a" 
}

variable "ami_id" { 
  type = string 
  default = "ami-021aaf3749be66813" 
}

variable "instance_type" {
  type = string
  default = "t3.micro" 
}

variable "key_name" { 
  type = string 
  default = null 
}

variable "ssh_allowed_cidr" { 
  type = string 
  default = "0.0.0.0/0" 
}

variable "bucket_prefix" {
  type = string 
  default = "terraform-demo-infra"
}
