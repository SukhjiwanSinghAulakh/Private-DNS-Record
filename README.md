# Azure Private DNS Records Terraform Module

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-Infrastructure-7B42BC?logo=terraform&logoColor=white" alt="Terraform">
  <img src="https://img.shields.io/badge/Azure-Private%20DNS-0078D4?logo=microsoftazure&logoColor=white" alt="Azure">
  <img src="https://img.shields.io/badge/Status-Active-success" alt="Status">
</p>

## Overview

This Terraform module creates and manages Azure Private DNS A Records using reusable and scalable configurations.

The module supports multiple DNS records using `for_each`, allowing you to manage DNS records for different applications and environments from a single Terraform configuration.

### Features

- Create multiple Azure Private DNS A Records.
- Supports multiple Private DNS Zones.
- Uses `for_each` for dynamic resource creation.
- Configurable DNS record name.
- Configurable TTL (Time To Live).
- Supports multiple private IP addresses.
- Supports custom resource tags.
- Reusable module for Dev, QA, and Production environments.
- Uses Terraform variables for flexible configuration.

## Architecture

```text
Azure Resource Group
       |
       | 
       +--------------------------+
       |                          |
 Private DNS Zone             Private DNS Zone
 app.service.com                mono.net
       |                          |
       |                          |
   keyvault                     storage
       |                          |
   10.0.3.4                     10.1.3.4

       |
 Private DNS Zone
    micro.com
       |
    postgres
       |
    10.2.2.4
```

## Repository Structure

```text
Private-DNS-Records/
│
├── main.tf
├── variable.tf
├── terraform.tf
├── output.tf
└── README.md
```

## Requirements

| Name | Version |
|---|---|
| Terraform | >= 1.5.0 |
| AzureRM Provider | >= 4.0.0 |
| Cloud | Microsoft Azure |

## Usage

Add the following module configuration to your environment's `main.tf`.

```hcl
module "private_dns_records" {

  source = "git::https://github.com/USERNAME/Private-DNS-Records.git"

  environment = var.environment

  dns_records = var.dns_records
}
```

## Input Variables

### terraform.tf

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.0.0"
    }
  }
}
```

### variable.tf

```hcl
variable "environment" {
  description = "Deployment environment name"
  type        = string
}

variable "dns_records" {
  description = "Map of Azure Private DNS A records"

  type = map(object({

    name                = string
    private_dns_zone_name = string
    resource_group_name = string
    ttl                 = number
    records             = list(string)
    tags                = map(string)

  }))
}
```

## Environment Configuration Example

Add the following configuration to your environment's `terraform.tfvars`.

```hcl
environment = "dev"

dns_records = {

  app_service_dns = {

    name                = "keyvault"
    private_dns_zone_name = "app.service.com"
    resource_group_name = "dev-rg-india"
    ttl                 = 300

    records = ["10.0.3.4"]

    tags = {
      Project     = "nxtops-on-app-service-Terraform"
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }

  mono_dns = {

    name                = "storage"
    private_dns_zone_name = "mono.net"
    resource_group_name = "dev-rg-india"
    ttl                 = 300

    records = ["10.1.3.4"]

    tags = {
      Project     = "nxtops-on-mono-Terraform"
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }

  micro_dns = {

    name                = "postgres"
    private_dns_zone_name = "micro.com"
    resource_group_name = "dev-rg-india"
    ttl                 = 300

    records = ["10.2.2.4"]

    tags = {
      Project     = "nxtops-on-micro-Terraform"
      Environment = "Dev"
      ManagedBy   = "Terraform"
    }
  }
}
```

## Deployment

Initialize Terraform:

```bash
terraform init
```

Validate Terraform configuration:

```bash
terraform validate
```

Check Terraform execution plan:

```bash
terraform plan
```

Deploy Azure Private DNS Records:

```bash
terraform apply
```

Destroy Terraform resources:

```bash
terraform destroy
```

## Important Notes

- Private DNS Zones must already exist before creating DNS records.
- The Resource Group must contain the specified Private DNS Zone.
- The supplied IP addresses must be valid private IP addresses for the intended resources.
- DNS record names must be unique within their respective DNS zones.
- Ensure the Private DNS Zone is linked to the required Virtual Network for private name resolution.
- Update the example IP addresses according to your actual Azure resources.

## Author

**Sukhjiwan Singh**

Senior DevSecOps Engineer | Azure | Terraform | Kubernetes | CI/CD

GitHub: https://github.com/SukhjiwanSinghAulakh
