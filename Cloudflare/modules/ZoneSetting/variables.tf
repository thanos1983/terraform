variable "zone_id" {
  description = "A Cloudflare zone_id is the unique 32-character string identifier for a specific domain (zone) in your account."
  type        = string
}

variable "setting_id" {
  description = "In Cloudflare's API and Terraform provider, setting_id is the string identifier for a specific configuration option."
  type        = string
}

variable "value" {
  description = "The type representing the configuration value assigned to a specific setting_id."
  type        = string
}
