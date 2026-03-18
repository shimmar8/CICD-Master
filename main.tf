provider "aws" {
    region     = "us-east-1"
    access_key = "AKIAR7NNJQ4HJZDJ4ZWM"
    secret_key = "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"
    }
terraform {
  backend "s3" {
    bucket = "terraform-state-bucket"
    key = "dev/terraform.tfstate"
    region     = "us-east-1"
    dynamodb_table = "terraform-lock"
    
  }
}
resource "aws_instance" "web" {
    ami = "ami-02dfbd4ff395f2a1b"
    instance_type = "t3.small"

    tags = {
      Name = "Terraform-CICD"
    }
  
}