terraform {
  backend "azurerm" {
    resource_group_name  = "rg-pavan-tfstate"
    storage_account_name = "stpavantf12345"
    container_name       = "tfstate"
    key                  = "enterprise-day01-dev.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }
}