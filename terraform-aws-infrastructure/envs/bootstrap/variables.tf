// envs/bootstrap/variables.tf
variable "region" {
  description = "AWS region where the state bucket and lock table will live."
  type        = string
  default     = "eu-south-1"
}

variable "bucket_name" {
  type        = string
  default     = "infrastructure-terraform-state"
}

variable "lock_table_name" {
  type        = string
  default     = "infrastructure-terraform-locks"
}

variable "kms_key_arn" {
  description = "Optional KMS key ARN for encrypting the bucket (defaults to SSE-S3)."
  type        = string
  default     = null
}

variable "tags" {
  type    = map(string)
  default = {}
}
