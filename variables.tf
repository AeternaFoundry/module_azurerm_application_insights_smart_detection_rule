variable "application_insights_smart_detection_rules" {
  description = <<EOT
Map of application_insights_smart_detection_rules, attributes below
Required:
    - application_insights_id
    - name
Optional:
    - additional_email_recipients
    - enabled
    - send_emails_to_subscription_owners
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_insights_id            = string
    name                               = string
    additional_email_recipients        = optional(set(string))
    enabled                            = optional(bool)
    send_emails_to_subscription_owners = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.application_insights_smart_detection_rules : (
        contains(["Slow page load time", "Slow server response time", "Long dependency duration", "Degradation in server response time", "Degradation in dependency duration", "Degradation in trace severity ratio", "Abnormal rise in exception volume", "Potential memory leak detected", "Potential security issue detected", "Abnormal rise in daily data volume"], v.name)
      )
    ])
    error_message = "must be one of: \"Slow page load time\", \"Slow server response time\", \"Long dependency duration\", \"Degradation in server response time\", \"Degradation in dependency duration\", \"Degradation in trace severity ratio\", \"Abnormal rise in exception volume\", \"Potential memory leak detected\", \"Potential security issue detected\", \"Abnormal rise in daily data volume\""
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_smart_detection_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.application_insights_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

