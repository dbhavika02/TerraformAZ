# locals {
#   #   common_tags = {
#   #     environment = var.environment
#   #     lob         = "banking"
#   #     stage       = "alpha"
#   #   }
#   nsg_rules = {
#     "allow_http" = {
#       priority               = 100
#       destination_port_range = "80"
#       description            = "Allow HTTP"
#     },
#     "allow_https" = {
#       priority               = 110
#       destination_port_range = "443"
#       description            = "Allow HTTPS"
#     }
#   }
# }

locals {
  formatted_name    = lower(replace(var.project_name, " ", "-"))
  merge_tags        = merge(var.default_tag, var.environment_tag)
  storage_formatted = replace(replace(lower(substr(var.storage_account_name, 0, 23)), "!", ""), " ", "")

  formatted_port = split(",", var.allowed_ports)
  nsg_rule_names = join("-", [for port in local.formatted_port : "port-${port}"])

  vm_size = lookup(var.vm_sizes, var.environment, lower("dev"))

  user_location    = ["eastus", "westus", "eastus"]
  default_location = ["centralus"]

  unique_location = toset(concat(local.user_location, local.default_location))

  abs_monthly_costs = [for cost in var.monthly_costs : abs(cost)]
  max_monthly_costs = max(local.abs_monthly_costs...)                                # "..." spreads the list into separate numbers
  avg_monthly_cost  = sum(local.abs_monthly_costs) / length(local.abs_monthly_costs) # no avg() in Terraform, so sum / count


  current_time  = timestamp()
  resource_name = formatdate("YYYYMMDD", local.current_time)
  tag_date      = formatdate("DD-MM-YYYY", local.current_time)

  config_content = sensitive(file("${path.module}/config.json"))

}


