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
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

