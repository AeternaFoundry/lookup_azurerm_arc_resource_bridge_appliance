variable "arc_resource_bridge_appliance_lookup" {
  description = <<EOT
Map of arc_resource_bridge_appliance_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.arc_resource_bridge_appliance_lookup : (
        (length(v.name) >= 1 && length(v.name) <= 260) && (can(regex("[^+#%&'?/,%\\\\]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 1 and 260 characters; any of '+', '#', '%', '&', ''', '?', '/', ',', '%', '&', '\\', are not allowed"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_resource_bridge_appliance_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_resource_bridge_appliance_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_resource_bridge_appliance_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.arc_resource_bridge_appliance_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

