# terraform-rds-production

Production-ready AWS RDS Terraform module with private subnet deployment, encryption, automated backups, Performance Insights, and security best practices.

## Features

- **Private subnet only** — No public access, ever
- **Encrypted storage** — AES-256 encryption at rest by default
- **gp3 storage** — Cost-optimized storage (not gp2)
- **Security group** — Least-privilege access via SG or CIDR rules
- **Multi-AZ** — Optional high-availability deployment
- **Automated backups** — Configurable retention period
- **Performance Insights** — Optional monitoring
- **Parameter group** — Custom DB parameters support
- **Deletion protection** — Enabled by default

## Usage

### Basic (MySQL, single-AZ, dev)

```hcl
module "rds" {
  source = "github.com/akshayghalme/terraform-rds-production"

  identifier    = "my-app-db"
  engine        = "mysql"
  instance_class = "db.t3.micro"

  database_name   = "myapp"
  master_username = "admin"
  master_password = var.db_password

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.database_subnet_ids

  allowed_security_group_ids = [module.app.security_group_id]

  tags = { Environment = "dev" }
}
```

### Production (PostgreSQL, Multi-AZ)

```hcl
module "rds" {
  source = "github.com/akshayghalme/terraform-rds-production"

  identifier    = "prod-db"
  engine        = "postgres"
  engine_version = "15"
  instance_class = "db.r6g.large"

  allocated_storage = 100
  multi_az          = true

  database_name   = "production"
  master_username = "dbadmin"
  master_password = var.db_password
  port            = 5432

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.database_subnet_ids

  allowed_security_group_ids = [module.app.security_group_id]

  backup_retention_period      = 30
  performance_insights_enabled = true
  cloudwatch_log_exports       = ["postgresql"]

  tags = { Environment = "production" }
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `identifier` | Unique RDS identifier | `string` | — |
| `engine` | DB engine | `string` | `mysql` |
| `engine_version` | Engine version | `string` | `8.0` |
| `instance_class` | Instance class | `string` | `db.t3.micro` |
| `allocated_storage` | Storage in GB | `number` | `20` |
| `storage_type` | Storage type | `string` | `gp3` |
| `database_name` | Database name | `string` | — |
| `master_username` | Master username | `string` | `admin` |
| `master_password` | Master password | `string` | — |
| `port` | DB port | `number` | `3306` |
| `multi_az` | Multi-AZ deployment | `bool` | `false` |
| `vpc_id` | VPC ID | `string` | — |
| `subnet_ids` | Private subnet IDs | `list(string)` | — |
| `deletion_protection` | Prevent accidental deletion | `bool` | `true` |

## Outputs

| Name | Description |
|------|-------------|
| `endpoint` | Connection endpoint |
| `address` | Hostname |
| `port` | Port number |
| `security_group_id` | RDS security group ID |

## Need More?

**[Production Bundle →](https://akshayghalme.com/store)** includes:
- RDS Proxy for connection pooling
- CloudWatch alarms (CPU, connections, storage, replication lag)
- Automated snapshot management with cross-region copy
- Multi-environment configs (dev/staging/prod)
- Read replica setup

## License

MIT

## Author

**Akshay Ghalme** — [akshayghalme.com](https://akshayghalme.com)
