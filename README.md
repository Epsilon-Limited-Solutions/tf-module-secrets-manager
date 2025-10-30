# tf-module-secrets-manager

AWS Secrets Manager with KMS encryption and rotation.

## Usage

```hcl
module "db_password" {
  source = "./tf-module-secrets-manager"

  secret_name   = "production/database/master-password"
  environment   = "production"
  description   = "RDS master password"
  kms_key_id    = module.kms.key_id
  secret_string = random_password.db.result
}
```
