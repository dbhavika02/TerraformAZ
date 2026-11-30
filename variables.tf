# variable "name" {
#   default = "tfvmex"
# }


# variable "location" {
#   type    = string
#   default = "North Europe"
# }

# variable "environment" {
#   type        = string
#   description = "The env type"
#   default     = "dev"
# }

# variable "storage_disk" {
#   type        = number
#   description = "the disk size"
#   default     = 80
# }

# variable "is_delete" {
#   type        = bool
#   description = "the default behavior to os disk upon vm termination "
#   default     = true
# }

# variable "allowed_locations" {
#   type        = list(string)
#   description = "List of allowed locations"
#   default     = ["West Europe", "North Europe", "East US"]
# }

# variable "resource_tags" {
#   type        = map(string)
#   description = "tags to apply to the resources"
#   default = {
#     "environment" = "stagging"
#     "managed_by"  = "terraform"
#     "department"  = "devops"
#   }
# }

# variable "network_config" {
#   type        = tuple([string, string, number])
#   description = "Network configuration (VNET address, subnet address, subnet mask)"
#   default     = ["10.0.0.0/16", "10.0.2.0", 24]
# }

# variable "allowed_vm_sizes" {
#   type        = list(string)
#   description = "Allowed VM Sizes"
#   default     = ["Standard_DS1_v2", "Standard_DS2_v2", "Standard_DS3_v2"]
# }

# variable "vm_config" {
#   type = object({
#     size      = string
#     publisher = string
#     offer     = string
#     sku       = string
#     version   = string
#   })
#   description = "Virtual machine Configuration"
#   default = {
#     size      = "Standard_DS1_v2"
#     publisher = "Canonical"
#     offer     = "0001-com-ubuntu-server-jammy"
#     sku       = "22_04-lts"
#     version   = "latest"
#   }
# }


# variable "storage_account_name" {
#   type        = set(string)
#   description = "Name of storage acc"
#   default     = ["tfvmexstacc1", "tfvmexstacc2"]
# }



#Functions 

variable "location" {
  type    = string
  default = "North Europe"
}
variable "project_name" {
  type        = string
  description = "name of the project"
  default     = "Project ALPHA Resource"
}

variable "default_tag" {
  type = map(string)
  default = {
    company    = "TechCorp"
    managed_by = "terraform"
  }
}

variable "environment_tag" {
  type = map(string)
  default = {
    environment = "production"
    cost_center = "cc-123"
  }
}

variable "storage_account_name" {
  type        = string
  description = "Name of storage acc"
  default     = "techlearning with! Bhavika should be formatted"
}

variable "environment" {
  type        = string
  description = "The env type"
  default     = "dev"
}

variable "allowed_ports" {
  type    = string
  default = "80,443,8080,3306"
}
