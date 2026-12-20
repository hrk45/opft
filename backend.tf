terraform {
  backend "s3" {
    bucket  = "opf-bucket-terraform-example" # Ensure this matches your created bucket name
    key     = "opft/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}