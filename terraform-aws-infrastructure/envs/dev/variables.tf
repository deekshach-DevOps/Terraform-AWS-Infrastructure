// envs/dev/variables.tf

variable "region" {
  type        = string
  description = "AWS region"
  default     = "eu-south-1" // Milan
}

variable "name" {
  type        = string
  description = "Name prefix for resources"
  default     = "dev-vpc"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR for VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
}

variable "private_subnet_cidrs" {
  type        = list(string)
}

variable "enable_nat_gateway" {
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  type        = bool
  default     = true
}

variable "tags" {
  type        = map(string)
  default     = {}
}
