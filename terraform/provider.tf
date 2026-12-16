terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
  backend "s3" {
    bucket = "andrew-terraform-states"
    region = "eu-west-2"
    key    = "andrew-eks/terraform.tfstate"
  }
}

provider "aws" {
  region = "eu-west-2"
  default_tags {
    tags = {
      BillingID = "Andrew-Toms"
      Project   = "Non-Prod-Cluster"
      terraform = true
    }
  }
}
