resource "azurerm_resource_group" "rg" {
  name     = "rg-enterprise-dev"
  location = var.location

  tags = {
    Environment = "dev"
    Project     = "enterprise-3-tier"
    ManagedBy   = "terraform"
  }
}

module "networking" {
  source = "../../modules/networking"

  vnet_name           = "vnet-enterprise-dev"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  vnet_address_space = ["10.0.0.0/16"]

  subnets = {
    "snet-web-dev" = "10.0.1.0/24"
    "snet-app-dev" = "10.0.2.0/24"
    "snet-db-dev"  = "10.0.3.0/24"
  }
}

module "security" {
  source = "../../modules/security"

  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  nsgs = {
    "nsg-web-dev" = {}
    "nsg-app-dev" = {}
    "nsg-db-dev"  = {}
  }
}

locals {
  subnet_nsg_mapping = {
    "snet-web-dev" = "nsg-web-dev"
    "snet-app-dev" = "nsg-app-dev"
    "snet-db-dev"  = "nsg-db-dev"
  }
}

resource "azurerm_subnet_network_security_group_association" "association" {
  for_each = local.subnet_nsg_mapping

  subnet_id                 = module.networking.subnet_ids[each.key]
  network_security_group_id = module.security.nsg_ids[each.value]
}

module "compute" {
  source = "../../modules/compute"

  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name

  vm_size        = "Standard_B1s"
  admin_username = "azureuser"
  ssh_public_key =  var.ssh_public_key

  vms = {
    "vm-web-dev" = {
      subnet_id = module.networking.subnet_ids["snet-web-dev"]
    }

    "vm-app-dev" = {
      subnet_id = module.networking.subnet_ids["snet-app-dev"]
    }

    "vm-db-dev" = {
      subnet_id = module.networking.subnet_ids["snet-db-dev"]
    }
  }
}