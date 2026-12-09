variable "dev_center_attached_networks" {
  description = <<EOT
Map of dev_center_attached_networks, attributes below
Required:
    - dev_center_id
    - name
    - network_connection_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    dev_center_id         = string
    name                  = string
    network_connection_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dev_center_attached_networks : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

