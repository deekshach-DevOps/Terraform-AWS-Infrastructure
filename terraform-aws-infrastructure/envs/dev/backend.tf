// envs/dev/backend.tf

terraform {
  backend "s3" {
    bucket         = "infrastructure-terraform-state"
    key            = "vpc/dev/terraform.tfstate"
    region         = "eu-south-1"
    dynamodb_table = "infrastructure-terraform-locks"
    encrypt        = true
  }
}
