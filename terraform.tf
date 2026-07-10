terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend s3 {
    bucket = "aakashsethi-terraform-state-2026"
    dynamodb_table = "backend_table"
    region = "ap-south-1"
    key = "terraform.tfstate"
  }
}

