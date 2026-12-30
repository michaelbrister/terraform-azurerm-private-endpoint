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

run "caf_name" {
  command = plan
  assert {
    condition     = local.name == "pep-orders-dev-eus-01"
    error_message = "Failed caf name check."
  }
}

run "optional_components" {
  command = plan
  variables {
    location_short = null
    instance       = null
  }
  assert {
    condition     = local.name == "pep-orders-dev"
    error_message = "Failed optional components check."
  }
}

run "reject_invalid_workload" {
  command = plan
  variables { workload = "bad--name" }
  expect_failures = [var.workload]
}

run "tag_precedence" {
  command = plan
  assert {
    condition     = local.tags.ManagedBy == "platform" && local.tags.Environment == "dev" && local.tags.Workload == "Orders"
    error_message = "Failed tag precedence check."
  }
}

run "reject_wrong_prefix" {
  command = plan
  variables { name_override = "wrong-orders-dev" }
  expect_failures = [var.name_override]
}

run "reject_oversized_name" {
  command = plan
  variables { workload = format("%0130d", 1) }
  expect_failures = [var.name_override]
}
