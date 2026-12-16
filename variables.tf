variable "virtual_desktop_scaling_plan_host_pool_associations" {
  description = <<EOT
Map of virtual_desktop_scaling_plan_host_pool_associations, attributes below
Required:
    - enabled
    - host_pool_id
    - scaling_plan_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    enabled         = bool
    host_pool_id    = string
    scaling_plan_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_scaling_plan_host_pool_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.scaling_plan_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.virtual_desktop_scaling_plan_host_pool_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.host_pool_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

