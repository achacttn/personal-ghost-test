terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.67.0"
    }
  }

  required_version = ">= 0.14.9"
}

provider "aws" {
  region = "us-east-2"
}

resource "aws_db_instance" "rds030F1" {
  allocated_storage = 10
  username          = "fakeUsername"
  password          = "fakeUserPassword"
  engine            = "mysql"
  instance_class    = "db.t1.micro"

  iam_database_authentication_enabled = false
}
