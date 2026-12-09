variable "shield_drt_access_role_arn_associations" {
  description = <<EOT
Map of shield_drt_access_role_arn_associations, attributes below
Required:
    - role_arn
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    role_arn = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

