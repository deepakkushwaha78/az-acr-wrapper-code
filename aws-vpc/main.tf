terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region  = "ap-south-1"
  profile = "buildpiper-terraform"

  allowed_account_ids = ["127070153158"]
}

resource "aws_vpc" "poc" {
  cidr_block           = "10.100.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "buildpiper-onprem-poc-vpc"
    Environment = "POC"
    ManagedBy   = "Terraform"
    Platform    = "BuildPiper"
  }
}

output "vpc_id" {
  value = aws_vpc.poc.id
}
