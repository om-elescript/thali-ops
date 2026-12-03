provider "aws" {
  region                      = "ap-south-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  endpoints { ec2 = "http://localhost:4566" }
}

module "network" {
  source   = "../../modules/network"
  env      = "prod"
  vpc_cidr = "10.20.0.0/16"
}