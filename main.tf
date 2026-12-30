resource "azurerm_private_endpoint" "this" {
  name                = local.name
  resource_group_name = var.resource_group_name
  location            = var.location
  subnet_id           = var.subnet_id
  tags                = local.tags
  private_service_connection {
    name                           = var.connection_name
    private_connection_resource_id = var.private_connection_resource_id
    is_manual_connection           = false
    subresource_names              = var.subresource_names
  }
  private_dns_zone_group {
    name                 = var.zone_group_name
    private_dns_zone_ids = var.private_dns_zone_ids
  }
}
