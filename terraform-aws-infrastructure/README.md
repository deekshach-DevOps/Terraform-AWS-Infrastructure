# terraform-aws-infrastructure — VPC (modular)

This repository provisions an AWS VPC with:
- 2 public + 2 private subnets
- Internet Gateway (IGW)
- NAT Gateway (single or per-AZ)
- Public & private route tables and associations

**Scope:** Networking only (VPC and associated resources). No EKS content in this repo.

\1

## Bootstrap remote state (run first)

Use Terraform to create the S3 bucket and DynamoDB lock table (no console needed).

```bash
cd envs/bootstrap
terraform init
terraform apply -var-file=bootstrap.tfvars
```

After it finishes, the state backend resources will exist:
- S3 bucket: `infrastructure-terraform-state`
- DynamoDB table: `infrastructure-terraform-locks`

Then proceed with your target environment:
```bash
cd ../dev
terraform init -reconfigure \      -backend-config="bucket=infrastructure-terraform-state" \      -backend-config="dynamodb_table=infrastructure-terraform-locks" \      -backend-config="region=eu-south-1"
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```


## Repo layout
```
.
├── modules
│   └── vpc
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── envs
    ├── dev
    │   ├── backend.tf
    │   ├── main.tf
    │   ├── providers.tf
    │   ├── variables.tf
    │   └── dev.tfvars
    └── prod
        ├── backend.tf
        ├── main.tf
        ├── providers.tf
        ├── variables.tf
        └── prod.tfvars
```

## Quick start (dev)
```bash
cd envs/dev
terraform init -reconfigure       -backend-config="bucket=infrastructure-terraform-state"       -backend-config="dynamodb_table=infrastructure-terraform-locks"       -backend-config="region=eu-south-1"

terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

## Module inputs
- `name` (string): base name, e.g. `dev-vpc`
- `vpc_cidr` (string)
- `public_subnet_cidrs` (list(string))
- `private_subnet_cidrs` (list(string))
- `enable_nat_gateway` (bool, default `true`)
- `single_nat_gateway` (bool, default `true`)
- `tags` (map(string))

### HA vs Cost
- Dev default: `single_nat_gateway = true` (1 NAT total)
- Prod suggestion: `single_nat_gateway = false` (1 NAT per AZ)

## Destroy
```bash
cd envs/dev
terraform destroy -var-file=dev.tfvars
```
