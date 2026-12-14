terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "5.64.0"
    }
  }

  backend "s3" {
    bucket = "terraform-state-test-n"
    key = "terraform.tfstate"
    region = "eu-west-2"
  }
}

provider "aws" {
  region = "eu-west-2"
}