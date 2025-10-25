vpc_cidr = "10.20.0.0/16"

public_subnet_cidrs = [
  "10.20.0.0/24",
  "10.20.1.0/24",
]

private_subnet_cidrs = [
  "10.20.100.0/24",
  "10.20.101.0/24",
]

single_nat_gateway = false // one NAT per AZ for HA

tags = {
  Owner       = "you"
  Application = "networking"
}
