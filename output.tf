
output "dns_record_ids" {

  value = {
    for key, record in azurerm_private_dns_a_record.record :
    key => record.id
  }
}

output "dns_record_fqdns" {

  value = {
    for key, record in azurerm_private_dns_a_record.record :
    key => record.fqdn
  }
}
