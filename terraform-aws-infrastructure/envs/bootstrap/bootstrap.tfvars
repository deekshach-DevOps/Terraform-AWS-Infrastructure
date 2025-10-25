# envs/bootstrap/bootstrap.tfvars
region          = "eu-south-1"
bucket_name     = "infrastructure-terraform-state"
lock_table_name = "infrastructure-terraform-locks"
tags = {
  Project     = "platform"
  Environment = "bootstrap"
  Owner       = "you"
}
