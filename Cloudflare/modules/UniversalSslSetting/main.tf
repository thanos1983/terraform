resource "cloudflare_universal_ssl_setting" "universal_ssl_setting" {
  zone_id = var.zone_id
  enabled = var.enabled
}
