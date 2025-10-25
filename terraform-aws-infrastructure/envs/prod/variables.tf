variable "region" {
  type        = string
  default     = "eu-south-1"
}

variable "name" {
  type    = string
  default = "prod-vpc"
}

variable "vpc_cidr" { type = string }
variable "public_subnet_cidrs" { type = list(string) }
variable "private_subnet_cidrs" { type = list(string) }
variable "enable_nat_gateway" { type = bool, default = true }
variable "single_nat_gateway" { type = bool, default = false } // Prefer HA in prod
variable "tags" { type = map(string), default = {} }
