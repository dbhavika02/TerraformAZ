resource "azurerm_resource_group" "example" {
  name     = "${var.name}-resources"
  location = var.location
}

resource "azurerm_storage_account" "example" {
  lifecycle {
    create_before_destroy = true
    # ignore_changes        = [tags]
    # prevent_destroy = true
    # replace_triggered_by = [azurerm_resource_group.example.id]
    # precondition {
    #   condition     = contains(var.allowed_locations, var.location)
    #   error_message = "Please enter a valid location"
    # }
  }
  for_each = var.storage_account_name
  name     = each.value
  # count = length(var.storage_account_name)
  # name = var.storage_account_name[count.index]
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location
  account_tier             = "Standard"
  account_replication_type = "GRS"

  tags = {
    environment = var.environment
  }
}
