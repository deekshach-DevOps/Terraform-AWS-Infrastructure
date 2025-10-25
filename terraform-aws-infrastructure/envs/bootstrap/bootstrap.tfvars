# envs/bootstrap/bootstrap.tfvars
region          = "eu-south-1"
bucket_name     = "infrastructure-terraform-state"
lock_table_name = "infrastructure-terraform-locks"
# kms_key_arn   = "arn:aws:kms:eu-south-1:123456789012:key/xxxx-xxxx" # optional
tags = {
  Project     = "platform"
  Environment = "bootstrap"
  Owner       = "you"
}
