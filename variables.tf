variable "name" {
  description = "The name of the API Management Service."
  type        = string
}

variable "location" {
  description = "The Azure region where the API Management Service will be created."
  type        = string
}

variable "resource_group_name" {
  description = "The name of the Resource Group where the API Management Service will be created."
  type        = string
}

variable "publisher_name" {
  description = "The publisher/company name."
  type        = string
}

variable "publisher_email" {
  description = "The publisher/company email."
  type        = string
}

variable "sku_name" {
  description = "SKU name in the format Tier_Capacity (for example: Developer_1, Premium_2, Consumption_0)."
  type        = string
}

variable "additional_location" {
  description = "Additional locations where the API Management Service will be deployed."
  type = list(object({
    location             = string
    capacity             = optional(number)
    zones                = optional(list(string))
    public_ip_address_id = optional(string)
    gateway_disabled     = optional(bool)
    virtual_network_configuration = optional(object({
      subnet_id = string
    }))
  }))
  default = []
}

variable "certificate" {
  description = "Certificates (up to 10) to be installed in API Management."
  type = list(object({
    encoded_certificate  = string
    store_name           = string
    certificate_password = optional(string)
  }))
  default = []
}

variable "client_certificate_enabled" {
  description = "Enforce a client certificate on each gateway request (supported only on Consumption SKU)."
  type        = bool
  default     = null
}

variable "delegation" {
  description = "Delegation settings for subscription and user registration requests."
  type = object({
    subscriptions_enabled     = optional(bool, false)
    user_registration_enabled = optional(bool, false)
    url                       = optional(string)
    validation_key            = optional(string)
  })
  default = null
}

variable "gateway_disabled" {
  description = "Disable gateway in the main region (supported only when additional locations are configured)."
  type        = bool
  default     = null
}

variable "min_api_version" {
  description = "Minimum API version accepted for control plane calls."
  type        = string
  default     = null
}

variable "zones" {
  description = "Availability zones for the primary location (Premium SKU only)."
  type        = list(string)
  default     = null
}

variable "identity" {
  description = "Managed identity configuration for API Management."
  type = object({
    type         = string
    identity_ids = optional(list(string))
  })
  default = null
}

variable "hostname_configuration" {
  description = "Custom hostname configurations for management, portal, developer portal, proxy and SCM endpoints."
  type = object({
    management = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool, false)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    portal = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool, false)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    developer_portal = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool, false)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    proxy = optional(list(object({
      default_ssl_binding             = optional(bool, false)
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool, false)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
    scm = optional(list(object({
      host_name                       = string
      key_vault_certificate_id        = optional(string)
      certificate                     = optional(string)
      certificate_password            = optional(string)
      negotiate_client_certificate    = optional(bool, false)
      ssl_keyvault_identity_client_id = optional(string)
    })), [])
  })
  default = null
}

variable "notification_sender_email" {
  description = "Email used as sender for API Management notifications."
  type        = string
  default     = null
}

variable "protocols" {
  description = "Protocol settings for API Management gateway."
  type = object({
    http2_enabled = optional(bool, false)
  })
  default = null
}

variable "security" {
  description = "TLS and cipher suite settings for gateway frontend and backend."
  type = object({
    backend_ssl30_enabled                               = optional(bool, false)
    backend_tls10_enabled                               = optional(bool, false)
    backend_tls11_enabled                               = optional(bool, false)
    frontend_ssl30_enabled                              = optional(bool, false)
    frontend_tls10_enabled                              = optional(bool, false)
    frontend_tls11_enabled                              = optional(bool, false)
    tls_ecdhe_ecdsa_with_aes128_cbc_sha_ciphers_enabled = optional(bool, false)
    tls_ecdhe_ecdsa_with_aes256_cbc_sha_ciphers_enabled = optional(bool, false)
    tls_ecdhe_rsa_with_aes128_cbc_sha_ciphers_enabled   = optional(bool, false)
    tls_ecdhe_rsa_with_aes256_cbc_sha_ciphers_enabled   = optional(bool, false)
    tls_rsa_with_aes128_cbc_sha256_ciphers_enabled      = optional(bool, false)
    tls_rsa_with_aes128_cbc_sha_ciphers_enabled         = optional(bool, false)
    tls_rsa_with_aes128_gcm_sha256_ciphers_enabled      = optional(bool, false)
    tls_rsa_with_aes256_gcm_sha384_ciphers_enabled      = optional(bool, false)
    tls_rsa_with_aes256_cbc_sha256_ciphers_enabled      = optional(bool, false)
    tls_rsa_with_aes256_cbc_sha_ciphers_enabled         = optional(bool, false)
    triple_des_ciphers_enabled                          = optional(bool)
  })
  default = null
}

variable "sign_in" {
  description = "Sign-in settings for the developer portal."
  type = object({
    enabled = bool
  })
  default = null
}

variable "sign_up" {
  description = "Sign-up settings for the developer portal."
  type = object({
    enabled = bool
    terms_of_service = optional(object({
      consent_required = bool
      enabled          = bool
      text             = optional(string)
    }))
  })
  default = null
}

variable "tenant_access" {
  description = "Tenant access configuration for API Management management API."
  type = object({
    enabled = bool
  })
  default = null
}

variable "public_ip_address_id" {
  description = "ID of a Standard SKU public IPv4 address."
  type        = string
  default     = null
}

variable "public_network_access_enabled" {
  description = "Allow public network access to the management plane."
  type        = bool
  default     = true
}

variable "virtual_network_type" {
  description = "Virtual network mode. Valid values are None, External or Internal."
  type        = string
  default     = "None"

  validation {
    condition     = contains(["None", "External", "Internal"], var.virtual_network_type)
    error_message = "virtual_network_type must be one of: None, External, Internal."
  }
}

variable "virtual_network_configuration" {
  description = "Virtual network configuration for API Management."
  type = object({
    subnet_id = string
  })
  default = null
}

variable "timeouts" {
  description = "Timeouts for create, read, update and delete operations."
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}

variable "tags" {
  description = "Tags to be merged with default CCoE tags."
  type        = map(string)
  default     = {}
}

variable "azure_ad_groups" {
  description = "Azure AD group object IDs that will receive RBAC role assignments on the API Management Service and its configured subnet."
  type        = list(string)
  default     = []
}

variable "role_definition_name" {
  description = "RBAC role name to assign to Azure AD groups."
  type        = string
  default     = "API Management Service Contributor"
}
