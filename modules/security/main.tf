resource "azurerm_network_security_group" "nsg" {
  for_each = var.nsgs

  name                = each.key
  location            = var.location
  resource_group_name = var.resource_group_name

  tags = {
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}

locals {
  security_rules = {
    web_http = {
      nsg_name = "nsg-web-dev"
      name     = "Allow-HTTP"
      priority = 100
      port     = "80"
      source   = "*"
    }

    web_https = {
      nsg_name = "nsg-web-dev"
      name     = "Allow-HTTPS"
      priority = 110
      port     = "443"
      source   = "*"
    }

    app_traffic = {
      nsg_name = "nsg-app-dev"
      name     = "Allow-Web-To-App"
      priority = 100
      port     = "8080"
      source   = "10.0.1.0/24"
    }

    db_traffic = {
      nsg_name = "nsg-db-dev"
      name     = "Allow-App-To-DB"
      priority = 100
      port     = "1433"
      source   = "10.0.2.0/24"
    }
  }
}

resource "azurerm_network_security_rule" "rules" {
  for_each = local.security_rules

  name                        = each.value.name
  priority                    = each.value.priority
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = each.value.port
  source_address_prefix       = each.value.source
  destination_address_prefix  = "*"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_name].name
}

locals {
  deny_rules = {
    web_deny = {
      nsg_name = "nsg-web-dev"
      name     = "Deny-Other-Web-Inbound"
    }

    app_deny = {
      nsg_name = "nsg-app-dev"
      name     = "Deny-Other-App-Inbound"
    }

    db_deny = {
      nsg_name = "nsg-db-dev"
      name     = "Deny-Other-DB-Inbound"
    }
  }
}

resource "azurerm_network_security_rule" "deny_rules" {
  for_each = local.deny_rules

  name                        = each.value.name
  priority                    = 400
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_name].name
}

