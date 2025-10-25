// modules/bootstrap-state/variables.tf

variable "bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state (3-63 chars, lowercase, no underscores)."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9.-]{3,63}$", var.bucket_name))
    error_message = "Bucket name must be 3-63 chars, lowercase letters, numbers, dots or hyphens."
  }
}

variable "lock_table_name" {
  description = "DynamoDB table name for state locks."
  type        = string
}

variable "environment" {
  description = "Environment label for tagging (e.g., platform)."
  type        = string
  default     = "platform"
}

variable "enable_versioning" {
  description = "Enable versioning on the state bucket."
  type        = bool
  default     = true
}

variable "enable_lifecycle" {
  description = "Enable lifecycle rules (e.g., abort incomplete multipart uploads)."
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "Optional KMS key ARN for bucket encryption (defaults to SSE-S3 if null)."
  type        = string
  default     = null
}

variable "tags" {
  description = "Common tags to apply."
  type        = map(string)
  default     = {}
}
