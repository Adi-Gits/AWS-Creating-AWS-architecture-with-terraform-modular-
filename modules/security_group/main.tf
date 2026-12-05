resource "aws_security_group" "this" {
  name = "${var.project_name}-sg"
  description = "Security group for Terraform practice EC2"
  vpc_id = var.vpc_id
  ingress {
      description = "SSH" 
      from_port = 22   
      to_port = 22
      protocol = "tcp"
      cidr_blocks = [var.ssh_allowed_cidr] 
  }

  ingress { 
      description = "HTTP"
      from_port = 80
      to_port = 80
      protocol = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
  }
  egress { 
      description = "All outbound" 
      from_port = 0
      to_port = 0
      protocol = "-1"
      cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { 
      Name = "${var.project_name}-sg" 
  }
}
