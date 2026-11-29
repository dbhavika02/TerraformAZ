resource "azurerm_resource_group" "rg" {
  name     = "${local.formatted_name}-rg"
  location = var.location

  tags = local.merge_tags
}

# resource "azurerm_storage_account" "example" {
#   lifecycle {
#     create_before_destroy = true
#     # ignore_changes        = [tags]
#     # prevent_destroy = true
#     # replace_triggered_by = [azurerm_resource_group.example.id]
#     # precondition {
#     #   condition     = contains(var.allowed_locations, var.location)
#     #   error_message = "Please enter a valid location"
#     # } 
#   }
#   for_each = var.storage_account_name
#   name     = each.value
#   # count = length(var.storage_account_name)
#   # name = var.storage_account_name[count.index]
#   resource_group_name      = azurerm_resource_group.example.name
#   location                 = azurerm_resource_group.example.location
#   account_tier             = "Standard"
#   account_replication_type = "GRS"

#   tags = {
#     environment = var.environment
#   }
# }


# resource "azurerm_network_security_group" "example" {
#   name                = var.environment == "dev" ? "dev-nsg" : "stage-nsg"
#   location            = azurerm_resource_group.example.location
#   resource_group_name = azurerm_resource_group.example.name

#   # Here's where we need the dynamic block
#   dynamic "security_rule" {
#     for_each = local.nsg_rules
#     content {
#       name                       = security_rule.key
#       priority                   = security_rule.value.priority
#       direction                  = "Inbound"
#       access                     = "Allow"
#       protocol                   = "Tcp"
#       source_port_range          = "*"
#       destination_port_range     = security_rule.value.destination_port_range
#       source_address_prefix      = "*"
#       destination_address_prefix = "*"
#       description                = security_rule.value.description
#     }
#   }
# }


resource "azurerm_storage_account" "example" {
  name                     = local.storage_formatted
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = "dev"
  }
}
