provider "azurerm" {
  features {}
}

module "private_endpoint" {
  source                         = "../.."
  workload                       = "orders"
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
