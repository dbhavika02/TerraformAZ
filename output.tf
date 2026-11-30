# # 

# output "rgname" {
#   value = azurerm_resource_group.example.name
# }

# # if there are multiple names then use it like below
# # output "rgname" {
# #   value = azurerm_resource_group.example[*].name
# # }

# # output "storage_name" {
# #   value = [for i in azurerm_storage_account.example : i.name]
# # }


# # Output the security rules
# output "security_rules" {
#   value = azurerm_network_security_group.example.security_rule
# }

# output "env" {
#   value = var.environment
# }


# output "demo" {
#   value = [for count in local.nsg_rules : count.description]
# }

# output "splat" {
#   value = local.nsg_rules[*].allow_http.description
# }

output "rgname" {
  value = azurerm_resource_group.rg.name
}

output "Storage_name" {
  value = azurerm_storage_account.example.name
}

output "nsg_rules_name" {
  value = local.nsg_rule_names
}

output "nsg_rules" {
  value = local.nsg_rules
}

output "security_name" {
  value = azurerm_network_security_group.example.name
}
