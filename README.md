# Azure Private Endpoint

## Usage

Place the calling root beside this module, configure AzureRM there and replace the sample values.

```hcl
module "private_endpoint" {
  source                         = "../terraform-azurerm-private-endpoint"
  workload                       = "orders"
  environment                    = "dev"
  resource_group_name            = "rg-orders-dev-eus-01"
  location                       = "eastus"
  subnet_id                      = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/virtualNetworks/vnet-orders-dev-eus-01/subnets/snet-orders-dev-eus-01"
  connection_name                = "psc-crordersdeveus01"
  private_connection_resource_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.ContainerRegistry/registries/crordersdeveus01"
  subresource_names              = ["registry"]
  zone_group_name                = "pdz-group-cr"
  private_dns_zone_ids           = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders-dev-eus-01/providers/Microsoft.Network/privateDnsZones/privatelink.azurecr.io"]
}
```

See the [basic example](examples/basic) and [complete example](examples/complete) for full configurations.

## Terratest

Run `make test` for offline input checks. Run `make test-integration` for the Go suite, including mocked Terraform plans and validation of both examples. The tests use temporary directories and do not provision Azure resources.

## Module checks

Run `make docs` after changing the interface. Run `make check` for formatting, validation, TFLint, mocked tests, documentation drift and a Trivy configuration scan. Run `make test-integration` for the provider-backed mock suite. See the CI workflow for tool versions.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.81 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | ~> 4.81 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_private_endpoint.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/private_endpoint) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_connection_name"></a> [connection\_name](#input\_connection\_name) | Connection name for the private endpoint. | `string` | n/a | yes |
| <a name="input_enable_default_tags"></a> [enable\_default\_tags](#input\_enable\_default\_tags) | When true, merges default CAF-aligned tags (Environment, Workload, ManagedBy) with var.tags. | `bool` | `true` | no |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment identifier used in CAF naming and default tags (e.g., dev, test, stg, prod). | `string` | n/a | yes |
| <a name="input_instance"></a> [instance](#input\_instance) | Optional instance suffix for CAF naming when deploying multiple instances (e.g., 001, 01). | `string` | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | Location for the private endpoint. | `string` | n/a | yes |
| <a name="input_location_short"></a> [location\_short](#input\_location\_short) | Optional short Azure region code for CAF naming (e.g., eus, eus2, wus2, weu, neu, uks, cac). Omit to keep names shorter. | `string` | `null` | no |
| <a name="input_name_override"></a> [name\_override](#input\_name\_override) | Optional explicit name using the pep CAF prefix. Azure length and character limits still apply. | `string` | `null` | no |
| <a name="input_private_connection_resource_id"></a> [private\_connection\_resource\_id](#input\_private\_connection\_resource\_id) | Private connection resource id for the private endpoint. | `string` | n/a | yes |
| <a name="input_private_dns_zone_ids"></a> [private\_dns\_zone\_ids](#input\_private\_dns\_zone\_ids) | Private dns zone ids for the private endpoint. | `list(string)` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group name for the private endpoint. | `string` | n/a | yes |
| <a name="input_subnet_id"></a> [subnet\_id](#input\_subnet\_id) | Subnet id for the private endpoint. | `string` | n/a | yes |
| <a name="input_subresource_names"></a> [subresource\_names](#input\_subresource\_names) | Subresource names for the private endpoint. | `list(string)` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of resource tags to apply to the resources. Overrides default tags on matching keys. | `map(string)` | `{}` | no |
| <a name="input_workload"></a> [workload](#input\_workload) | Short workload or application name used in CAF naming (pep-<workload>-<environment>[-<location\_short>][-<instance>]). | `string` | n/a | yes |
| <a name="input_zone_group_name"></a> [zone\_group\_name](#input\_zone\_group\_name) | Zone group name for the private endpoint. | `string` | n/a | yes |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_id"></a> [id](#output\_id) | Id of the private endpoint. |
| <a name="output_name"></a> [name](#output\_name) | Name of the private endpoint. |
| <a name="output_private_ip_address"></a> [private\_ip\_address](#output\_private\_ip\_address) | Primary private service connection IP. |
<!-- END_TF_DOCS -->