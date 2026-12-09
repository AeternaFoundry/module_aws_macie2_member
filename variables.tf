variable "macie2_members" {
  description = <<EOT
Map of macie2_members, attributes below
Required:
    - account_id
    - email
Optional:
    - invitation_disable_email_notification
    - invitation_message
    - invite
    - region
    - status
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - update (optional)
EOT

  type = map(object({
    account_id                            = string
    email                                 = string
    invitation_disable_email_notification = optional(bool)
    invitation_message                    = optional(string)
    invite                                = optional(bool)
    region                                = optional(string)
    status                                = optional(string)
    tags                                  = optional(map(string))
    tags_all                              = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

