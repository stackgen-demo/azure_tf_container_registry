output "registry_id" {
  description = "ID of the container registry"
  value       = azurerm_container_registry.this.id
}

output "login_server" {
  description = "Login server URL for the registry"
  value       = azurerm_container_registry.this.login_server
}

output "admin_username" {
  description = "Admin username (if admin_enabled)"
  value       = var.admin_enabled ? azurerm_container_registry.this.admin_username : null
}

output "admin_password" {
  description = "Admin password (if admin_enabled)"
  value       = var.admin_enabled ? azurerm_container_registry.this.admin_password : null
  sensitive   = true
}

output "registry_name" {
  description = "Name of the container registry"
  value       = azurerm_container_registry.this.name
}
