output "name" {
  description = "The name of the created API Management Service."
  value       = azurerm_api_management.api_management.name
}

output "id" {
  description = "The ID of the created API Management Service."
  value       = azurerm_api_management.api_management.id
}

output "gateway_url" {
  description = "The gateway URL of the API Management Service."
  value       = azurerm_api_management.api_management.gateway_url
}

output "management_api_url" {
  description = "The management API URL of the API Management Service."
  value       = azurerm_api_management.api_management.management_api_url
}

output "developer_portal_url" {
  description = "The developer portal URL of the API Management Service."
  value       = azurerm_api_management.api_management.developer_portal_url
}
