terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket                      = "thali-tfstate-ap-south-1"
    key                         = "prod/network.tfstate"
    region                      = "ap-south-1"
    encrypt                     = true
    use_lockfile                = true
    use_path_style              = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    endpoints                   = { s3 = "http://localhost:4566" }
  }
}

provider "aws" {
  region                      = "ap-south-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
  }
}

data "aws_availability_zones" "up" {
  state = "available"
}

locals {
  tags = { App = "thali", Env = var.env }
}

resource "aws_vpc" "thali" {
  cidr_block = var.vpc_cidr
  tags       = merge(local.tags, { Name = "thali-${var.env}" })
}

resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.thali.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, 1)
  availability_zone = data.aws_availability_zones.up.names[0]
}