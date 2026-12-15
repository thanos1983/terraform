variable "zone_id" {
  description = "The Cloudflare Zone Identifier."
  type        = string
}

variable "enabled" {
  description = "Disabling Universal SSL removes any currently active Universal SSL certificates for your zone from the edge and prevents any future Universal SSL certificates from being ordered."
  type        = bool
  validation {
    condition     = contains(["true", "false"], lower(tostring(var.enabled)))
    error_message = "Parameter must be 'true' or 'false'."
  }
  default = false
}
