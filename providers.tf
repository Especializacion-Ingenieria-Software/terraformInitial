terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    bucket = "ppmarl1.terraform.itm"
    key = "kubernetes/kubernetes.tfstate"
    encrypt = true
    region = "us-east-1"

    # CONFIGURACIÓN LOCAL (comentada porque causa problemas en GitHub Actions)
    # shared_credentials_files = ["$HOME/.aws/credentials"]
    # profile = "default"

    # NOTA: Sin estas líneas, Terraform buscará credenciales automáticamente:
    # - LOCAL: desde ~/.aws/credentials
    # - GITHUB ACTIONS: desde variables de entorno (AWS_ACCESS_KEY_ID, etc.)
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region

  # CONFIGURACIÓN LOCAL (comentada porque causa problemas en GitHub Actions)
  # shared_credentials_files = ["${var.shared_credentials_file}"]
  # profile = "${var.aws_profile}"

  # NOTA: Sin estas líneas, el provider buscará credenciales automáticamente:
  # - LOCAL: desde ~/.aws/credentials con profile "default"
  # - GITHUB ACTIONS: desde variables de entorno configuradas en GitHub Secrets
}
