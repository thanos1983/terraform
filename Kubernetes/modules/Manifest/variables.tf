variable "manifest" {
  description = "An object representation of the Kubernetes resource manifest."
  type = map(any)
}

variable "computed_fields" {
  description = "List of manifest fields whose values can be altered by the API server during 'apply'."
  type        = list(string)
  default     = ["metadata.annotations", "metadata.labels"]
}

variable "timeouts_block" {
  description = "The timeouts block allows you to specify timeouts for certain actions"
  type = object({
    create = optional(number)
    delete = optional(number)
    update = optional(number)
  })
  default = null
}

variable "wait_block" {
  description = "Configure waiter options."
  type = object({
    conditions_blocks = optional(list(object({
      status = optional(string)
      type   = optional(string)
    })), [])
    fields_blocks = optional(list(object({
      key        = string
      value      = string
      value_type = optional(string)
    })), [])
    rollout = optional(bool)
  })
  default = null
}
