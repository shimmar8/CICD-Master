provider "aws" {
    region     = "us-east-1"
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
