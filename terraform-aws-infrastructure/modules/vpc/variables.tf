// modules/vpc/variables.tf

variable "name" {
  description = "Base name for resources (e.g., dev-vpc)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of CIDRs for public subnets"
  type        = list(string)
  validation {
    condition     = length(var.public_subnet_cidrs) >= 2
    error_message = "Provide at least two public subnet CIDRs."
  }
}

variable "private_subnet_cidrs" {
  description = "List of CIDRs for private subnets"
  type        = list(string)
  validation {
    condition     = length(var.private_subnet_cidrs) >= 2
    error_message = "Provide at least two private subnet CIDRs."
  }
}

variable "enable_nat_gateway" {
  description = "Whether to create NAT Gateway(s)"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Use a single NAT (cost-optimized) vs one per AZ (HA)"
  type        = bool
  default     = true
  validation {
    condition     = var.single_nat_gateway || length(var.private_subnet_cidrs) == length(var.public_subnet_cidrs)
    error_message = "When single_nat_gateway = false, private and public subnet lists must be the same length."
  }
}

variable "tags" {
  description = "Map of common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
