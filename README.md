# terraform-vpc-production

Production-ready AWS VPC Terraform module with multi-AZ support, public/private/database subnet tiers, NAT Gateway (single or HA), and security best practices.

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                          VPC                                │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  Public       │  │  Public       │  │  Public       │      │
│  │  Subnet AZ-a  │  │  Subnet AZ-b  │  │  Subnet AZ-c  │      │
│  │  + NAT GW     │  │  (+ NAT GW)   │  │  (+ NAT GW)   │      │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘      │
│         │                  │                  │              │
│  ┌──────▼───────┐  ┌──────▼───────┐  ┌──────▼───────┐      │
│  │  Private      │  │  Private      │  │  Private      │      │
│  │  Subnet AZ-a  │  │  Subnet AZ-b  │  │  Subnet AZ-c  │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐      │
│  │  Database     │  │  Database     │  │  Database     │      │
│  │  Subnet AZ-a  │  │  Subnet AZ-b  │  │  Subnet AZ-c  │      │
│  └──────────────┘  └──────────────┘  └──────────────┘      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## Features

- **Multi-AZ** — Deploy across 2 or 3 availability zones
- **3-tier subnets** — Public, private, and database subnet tiers
- **NAT Gateway** — Single (cost-optimized) or one-per-AZ (high availability)
- **Database subnet group** — Ready for RDS deployment in private subnets
- **Security hardened** — Default security group locked down, no public DB exposure
- **Flexible** — Configurable CIDRs, AZs, and tagging
- **Production tested** — Based on architecture serving 1000+ customers

## Usage

### Basic (2 AZs, single NAT — cost optimized)

```hcl
module "vpc" {
  source = "github.com/akshayghalme/terraform-vpc-production"

  name               = "my-app"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b"]

  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

  single_nat_gateway = true

  tags = {
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}
```

### Production (3 AZs, HA NAT, database subnets)

```hcl
module "vpc" {
  source = "github.com/akshayghalme/terraform-vpc-production"

  name               = "production"
  vpc_cidr           = "10.0.0.0/16"
  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs  = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
  database_subnet_cidrs = ["10.0.21.0/24", "10.0.22.0/24", "10.0.23.0/24"]

  single_nat_gateway = false

  tags = {
    Environment = "production"
    ManagedBy   = "terraform"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `name` | Name prefix for all resources | `string` | — | yes |
| `vpc_cidr` | CIDR block for the VPC | `string` | `10.0.0.0/16` | no |
| `availability_zones` | List of AZs to deploy into | `list(string)` | — | yes |
| `public_subnet_cidrs` | CIDR blocks for public subnets | `list(string)` | `["10.0.1.0/24", ...]` | no |
| `private_subnet_cidrs` | CIDR blocks for private subnets | `list(string)` | `["10.0.11.0/24", ...]` | no |
| `database_subnet_cidrs` | CIDR blocks for database subnets | `list(string)` | `[]` | no |
| `single_nat_gateway` | Use single NAT (cost) vs one per AZ (HA) | `bool` | `true` | no |
| `tags` | Tags for all resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `vpc_id` | ID of the VPC |
| `vpc_cidr` | CIDR block of the VPC |
| `public_subnet_ids` | List of public subnet IDs |
| `private_subnet_ids` | List of private subnet IDs |
| `database_subnet_ids` | List of database subnet IDs |
| `database_subnet_group_name` | Name of the DB subnet group |
| `nat_gateway_ids` | List of NAT Gateway IDs |
| `availability_zones` | AZs used |

## Cost Optimization

| Setup | NAT Cost (~monthly) | Best For |
|-------|---------------------|----------|
| `single_nat_gateway = true` | ~$32 + data | Dev, staging, small prod |
| `single_nat_gateway = false` (3 AZ) | ~$96 + data | Production with HA requirements |

## Need More?

**[Production Bundle →](https://akshayghalme.com/store)** includes:
- Multi-environment configs (dev/staging/prod)
- VPC Peering between environments
- VPC Flow Logs to S3 & CloudWatch
- CIS Benchmark-compliant NACLs
- CloudWatch alarms for VPC metrics
- Architecture diagrams & deployment guide
- 30-day email support

## Requirements

| Name | Version |
|------|---------|
| Terraform | >= 1.5.0 |
| AWS Provider | >= 5.0 |

## License

MIT — see [LICENSE](LICENSE)

## Author

**Akshay Ghalme** — [akshayghalme.com](https://akshayghalme.com) · [LinkedIn](https://www.linkedin.com/in/akshay-ghalme/) · [GitHub](https://github.com/akshayghalme)
