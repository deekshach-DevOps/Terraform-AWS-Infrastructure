// envs/dev/dev.tfvars

vpc_cidr = "10.10.0.0/16"

public_subnet_cidrs = [
  "10.10.0.0/24",
  "10.10.1.0/24",
]

private_subnet_cidrs = [
  "10.10.100.0/24",
  "10.10.101.0/24",
]

// Cost-optimized by default; set to false for HA
single_nat_gateway = true

enable_nat_gateway = true

tags = {
  Owner       = "you"
  Application = "networking"
}
