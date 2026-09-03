# Module - Azure API Management
[![COE](https://img.shields.io/badge/Created%20By-CCoE-blue)]()
[![HCL](https://img.shields.io/badge/language-HCL-blueviolet)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/provider-Azure-blue)](https://registry.terraform.io/providers/hashicorp/azurerm/latest)

Module developed to standardize the creation of API Management resources on Microsoft Azure following CCoE guidelines.

## Compatibility Matrix

| Module Version | Terraform Version | AzureRM Version |
|----------------|-------------------| --------------- |
| v1.0.0         | >= 1.15.7         | >= 4.80.0       |
| v5.3.0         | >= 1.16.1         | = 5.3.0         |

## Specifying a version

To prevent your code from receiving unintended automatic updates, it is mandatory to pin the version using the `source` option.
By defining the `?ref=***` parameter in the URL, you specify the exact version of the module to use.

Note: The `?ref=***` refers to a Git tag on the module repository.

## Use case

### Non-Production / Basic Example (Standard V2 SKU)

The `StandardV2_1` SKU is the minimum corporate standard for non-production environments to guarantee VNet integration capabilities (the `Developer` SKU is not permitted).

```hcl
module "api_management_dev" {
  source              = "git::https://github.com/danilomnds/terraform-azurerm-api-management?ref=v5.3.0"
  name                = "apim-system-dev"
  location            = "Brazil South"
  resource_group_name = "rg-system-dev"
  publisher_name      = "Your Org Name"
  publisher_email     = "cloud-team@yourdomain.com.br"
  sku_name            = "StandardV2" # Standard V2 is the corporate minimum SKU for VNet integration

  virtual_network_type = "Internal"
  virtual_network_configuration = {
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-xxxxx-network/providers/Microsoft.Network/virtualNetworks/vnet-xxxxx/subnets/snet-apim-dev"
  }

  azure_ad_groups = [
    "00000000-0000-0000-0000-000000000000",
  ]

  tags = {
    environment = "dev"
    system      = "system"
  }
}
```

### Premium SKU inside Internal VNet (Production Standard)

Premium SKU is recommended for production environments in Brazil South (since PremiumV2 is not yet available in the region as of 06/07/2026).

```hcl
module "api_management_production" {
  source              = "git::https://github.com/danilomnds/terraform-azurerm-api-management?ref=v5.3.0"
  name                = "apim-system-prd"
  location            = "Brazil South"
  resource_group_name = "rg-system-prd"
  publisher_name      = "Your Org Name"
  publisher_email     = "cloud-team@yourdomain.com.br"
  sku_name            = "Premium" 

  virtual_network_type = "Internal"
  virtual_network_configuration = {
    subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-xxxxx-network/providers/Microsoft.Network/virtualNetworks/vnet-xxxxx/subnets/snet-apim"
  }

  azure_ad_groups = [
    "00000000-0000-0000-0000-000000000000",
  ]

  tags = {
    environment = "prd"
    system      = "system"
  }
}
```

## Input variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | API Management Service name | `string` | n/a | `Yes` |
| location | Azure region for the API Management Service | `string` | n/a | `Yes` |
| resource_group_name | Resource group name where the service will be created | `string` | n/a | `Yes` |
| publisher_name | Publisher/company name | `string` | n/a | `Yes` |
| publisher_email | Publisher/company email | `string` | n/a | `Yes` |
| sku_name | SKU in format `Tier_Capacity` | `string` | n/a | `Yes` |
| additional_location | Additional regions (with capacity, zones, public IP and optional subnet) | `list(object)` | `[]` | No |
| certificate | Certificates for `CertificateAuthority` or `Root` store | `list(object)` | `[]` | No |
| client_certificate_enabled | Enforce client certificate on gateway requests | `bool` | `null` | No |
| delegation | Delegation settings (`subscriptions_enabled`, `user_registration_enabled`, `url`, `validation_key`) | `object` | `null` | No |
| gateway_disabled | Disable gateway in main region | `bool` | `null` | No |
| min_api_version | Minimum control plane API version | `string` | `null` | No |
| zones | Availability zones for primary region | `list(string)` | `null` | No |
| identity | Managed identity configuration (`type`, `identity_ids`) | `object` | `null` | No |
| hostname_configuration | Custom hostnames for management, portal, developer portal, proxy and scm | `object` | `null` | No |
| notification_sender_email | Sender email used in notifications | `string` | `null` | No |
| protocols | Protocol settings (`http2_enabled`) | `object` | `null` | No |
| security | Gateway TLS and cipher settings | `object` | `null` | No |
| sign_in | Sign-in settings for developer portal | `object` | `null` | No |
| sign_up | Sign-up settings and optional terms of service | `object` | `null` | No |
| tenant_access | Tenant access setting (`enabled`) | `object` | `null` | No |
| public_ip_address_id | Standard public IPv4 address ID | `string` | `null` | No |
| public_network_access_enabled | Public management-plane access | `bool` | `true` | No |
| virtual_network_type | Virtual network mode: `None`, `External`, `Internal` | `string` | `"None"` | No |
| virtual_network_configuration | Virtual network subnet configuration (`subnet_id`) | `object` | `null` | No |
| timeouts | Resource operation timeouts (`create`, `read`, `update`, `delete`) | `object` | `null` | No |
| tags | Custom tags merged with CCoE default tags | `map(string)` | `{}` | No |
| azure_ad_groups | Azure AD group object IDs for RBAC assignment. When `virtual_network_configuration` is set, these groups also receive `Network Join Custom` on the configured subnet. | `list(string)` | `[]` | No |
| role_definition_name | RBAC role name assigned to `azure_ad_groups` | `string` | `"API Management Service Contributor"` | No |

## Output variables

| Name | Description |
|------|-------------|
| name | Name of the created API Management Service |
| id | ID of the created API Management Service |
| gateway_url | Gateway URL of the API Management Service |
| management_api_url | Management API URL of the API Management Service |
| developer_portal_url | Developer portal URL of the API Management Service |

## Documentation

Terraform Azure API Management: <br>
[https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/api_management)<br>

## Release Notes

### [v5.3.0] - 2026-09-03

#### Added
- When `virtual_network_configuration` is set, each `azure_ad_groups` entry receives the `Network Join Custom` role on the configured subnet.

#### Changed
- Upgraded the Terraform CLI requirement to `>= 1.16.1`.
- Pinned the AzureRM provider to `5.3.0`.
- Renamed the breaking input variable `azure_ad_group_object_ids` to `azure_ad_groups`.
- Updated module examples to use the `v5.3.0` GitHub source tag.

#### Compatibility
- Reviewed all `azurerm_api_management` arguments and blocks used by this module against AzureRM `5.3.0`; no unsupported parameters were found or removed.