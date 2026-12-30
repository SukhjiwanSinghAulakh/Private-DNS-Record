
data "azurerm_private_dns_zone" "dns" {

  for_each = var.dns_records

  name = each.value.private_dns_zone_name

  resource_group_name = each.value.resource_group_name
}
