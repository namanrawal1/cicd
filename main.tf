terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  cloud {
    organization = "namantf"
    workspaces {
      name = "my-new-workspace"
    }
  }
}

# Define provider configuration here
provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "naman_terraform" {
  ami           = "ami-068c0051b15cdb816"
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
  }
}
