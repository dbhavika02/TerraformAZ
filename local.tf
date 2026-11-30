locals {
  #   common_tags = {
  #     environment = var.environment
  #     lob         = "banking"
  #     stage       = "alpha"
  #   }
  nsg_rules = {
    "allow_http" = {
      priority               = 100
      destination_port_range = "80"
      description            = "Allow HTTP"
    },
    "allow_https" = {
      priority               = 110
      destination_port_range = "443"
      description            = "Allow HTTPS"
    }
  }
}

locals {
  formatted_name    = lower(replace(var.project_name, " ", "-"))
  merge_tags        = merge(var.default_tag, var.environment_tag)
  storage_formatted = replace(replace(lower(substr(var.storage_account_name, 0, 23)), "!", ""), " ", "")

  formatted_port = split(",", var.allowed_ports)
  nsg_rule_names = join("-", [for port in local.formatted_port : "port-${port}"])
}

