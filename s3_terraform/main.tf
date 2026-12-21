terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "6.75.0" }
  }
}
 
provider "aws" {
  region = "us-east-2"
}
 
resource "aws_s3_bucket" "my_bucket" {
  bucket = "harrybucket-1234"

  tags = {
    Name = "devopsss"
    Environment = "dev"
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_secretsmanager_secret" "my_manager" {
  name = "mysecretapp"
}


 
