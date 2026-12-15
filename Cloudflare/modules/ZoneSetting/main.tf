resource "cloudflare_zone_setting" "zone_setting" {
  zone_id    = var.zone_id
  setting_id = var.setting_id
  value      = var.value
}
