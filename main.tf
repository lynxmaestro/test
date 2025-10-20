resource "aws_vpc" "main" {
  cidr_block           = var.main_network
  instance_tenancy     = "default"
  enable_dns_hostnames = true

  tags = {
    Name    = "${var.project_name}-${var.project_env}-vpc"
    project = var.project_name
    env     = var.project_env
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "${var.project_name}-${var.project_env}-igw"
    project = var.project_name
    env     = var.project_env
  }
}


