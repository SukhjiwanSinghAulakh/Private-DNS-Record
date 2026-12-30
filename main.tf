
resource "azurerm_private_dns_a_record" "record" {

  for_each = var.dns_records

  name = each.value.name

  private_dns_zone_id = data.azurerm_private_dns_zone.dns[each.key].id

  ttl = each.value.ttl

  records = each.value.records

  tags = each.value.tags
}
