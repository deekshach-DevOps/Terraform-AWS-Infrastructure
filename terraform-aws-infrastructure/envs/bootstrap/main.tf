// envs/bootstrap/main.tf
module "bootstrap_state" {
  source          = "../../modules/bootstrap-state"
  bucket_name     = var.bucket_name
  lock_table_name = var.lock_table_name
  kms_key_arn     = var.kms_key_arn
  tags            = var.tags
}

output "bucket_name" {
  value = module.bootstrap_state.bucket_name
}

output "dynamodb_lock_table" {
  value = module.bootstrap_state.dynamodb_lock_table
}
