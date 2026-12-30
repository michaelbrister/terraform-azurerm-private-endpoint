output "id" {
  description = "Id of the private endpoint."
  value       = azurerm_private_endpoint.this.id
}

output "name" {
  description = "Name of the private endpoint."
  value       = azurerm_private_endpoint.this.name
}
output "private_ip_address" {
  description = "Primary private service connection IP."
  value       = azurerm_private_endpoint.this.private_service_connection[0].private_ip_address
}
