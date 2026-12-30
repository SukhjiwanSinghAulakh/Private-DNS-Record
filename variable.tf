
variable "dns_records" {

  description = "Private DNS A record configuration"

  type = map(object({

    name                  = string
    private_dns_zone_name = string
    resource_group_name   = string

    ttl     = optional(number, 300)
    records = list(string)

    tags = optional(map(string), {})
  }))
}
