# Container Registry Module

Creates an Azure Container Registry for storing and managing container images.

## Usage

```hcl
module "acr" {
  source = "./modules/container_registry"

  name                = "myacr123"
  resource_group_name = "se-rg"
  location            = "eastus"
  sku                 = "Basic"

  tags = {
    environment = "workshop"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Registry name (globally unique, alphanumeric) | string | — | yes |
| resource_group_name | Resource group name | string | — | yes |
| location | Azure region | string | — | yes |
| sku | Basic, Standard, or Premium | string | `Basic` | no |
| admin_enabled | Enable admin user | bool | `true` | no |
| tags | Resource tags | map(string) | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| registry_id | Resource ID |
| login_server | Login server URL |
| admin_username | Admin username |
| admin_password | Admin password (sensitive) |
| registry_name | Registry name |
