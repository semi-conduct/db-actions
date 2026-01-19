<!-- BEGIN_TF_DOCS -->
# MySQL User Access Terraform Module

This module manages **MySQL users and database-level permissions**  
for **MySQL / RDS MySQL**.

## Key Principles

- Least privilege access
- No hard-coded secrets
- Terraform-managed grants
- PCI DSS / SOC2 aligned

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_mysql"></a> [mysql](#requirement_mysql) | >= 3.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_mysql"></a> [mysql](#provider_mysql) | >= 3.0 |
| <a name="provider_random"></a> [random](#provider_random) | n/a |

## Resources

| Name | Type |
|------|------|
| [mysql_grant.db_grants](https://registry.terraform.io/providers/petoju/mysql/latest/docs/resources/grant) | resource |
| [mysql_grant.global_grants](https://registry.terraform.io/providers/petoju/mysql/latest/docs/resources/grant) | resource |
| [mysql_user.this](https://registry.terraform.io/providers/petoju/mysql/latest/docs/resources/user) | resource |
| [random_password.mysql_user_nopass](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_db_host"></a> [db_host](#input_db_host) | n/a | `string` | `"mysql.local"` | no |
| <a name="input_mysql_users"></a> [mysql_users](#input_mysql_users) | n/a | <pre>map(object({<br/>    password      = optional(string, null)<br/>    host          = optional(string, "%")<br/>    databases     = optional(list(string), [])<br/>    db_grants     = optional(list(string), [])<br/>    global_grants = optional(list(string), [])<br/>    tls_option    = optional(string, "NONE")<br/>  }))</pre> | `{}` | no |
| <a name="input_privileges_pass"></a> [privileges_pass](#input_privileges_pass) | n/a | `string` | `"123"` | no |
| <a name="input_privileges_user"></a> [privileges_user](#input_privileges_user) | n/a | `string` | `"root"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_users"></a> [users](#output_users) | n/a |

## Security & Compliance Notes

- Passwords are generated securely using Terraform `random_password`
- Sensitive values are marked and not displayed in Terraform output
- Database schema changes are **out of scope** for this module
- Recommended to integrate with AWS Secrets Manager in production

## Audit Evidence

- Terraform state (encrypted backend)
- Git version control
- Pull request approval history

## Example:
```hcl
  module "mysql" {
    source = "git::https://github.com/semi-conduct/db-actions.git?ref=v0.1.0"

    db_host         = "mysql.local"
    privileges_user = "root"
    privileges_pass = "123"

    mysql_users = {
      test = {
        db_grants  = ["SELECT", "CREATE", "DROP"]
        databases  = ["testdb", "sampledb"]
        tls_option = "SSL"
      }
      google = {
        global_grants = ["ALL PRIVILEGES"]
      }
    }
  }
```
<!-- END_TF_DOCS --> 