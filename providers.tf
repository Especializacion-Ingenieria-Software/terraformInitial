terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "${var.aws_region}"
  shared_credentials_files = ["${var.shared_credentials_file}"]
  profile = "${var.aws_profile}"
}
