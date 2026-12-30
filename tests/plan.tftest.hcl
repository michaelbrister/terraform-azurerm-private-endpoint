mock_provider "azurerm" {}

variables {
  workload                       = "Orders"
  environment                    = "dev"
  location_short                 = "eus"
  instance                       = "01"
  resource_group_name            = "rg-orders-dev-eus-01"
  location                       = "eastus"
  subnet_id                      = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/virtualNetworks/vnet-orders-dev-eus-01/subnets/snet-orders-dev-eus-01"
  connection_name                = "psc-crordersdeveus01"
  private_connection_resource_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.ContainerRegistry/registries/crordersdeveus01"
  subresource_names              = ["registry"]
  zone_group_name                = "pdz-group-cr"
  private_dns_zone_ids           = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/privateDnsZones/privatelink.azurecr.io"]
  tags                           = { ManagedBy = "platform" }
}

run "resolved_name" {
  command = plan
  assert {
    condition     = output.name == "pep-orders-dev-eus-01"
    error_message = "Failed resolved name check."
  }
}

run "private_endpoint_settings" {
  command = plan
  assert {
    condition     = azurerm_private_endpoint.this.subnet_id == var.subnet_id && one(azurerm_private_endpoint.this.private_service_connection).private_connection_resource_id == var.private_connection_resource_id && one(one(azurerm_private_endpoint.this.private_dns_zone_group).private_dns_zone_ids) == one(var.private_dns_zone_ids)
    error_message = "Failed private endpoint settings check."
  }
}
