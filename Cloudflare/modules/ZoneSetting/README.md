# Provides a Cloudflare Zone Setting Resource

## Sample of use:

```bash
module "cloudflare_zone_setting_<project>" {
  source     = "git::https://example.com/cloudflare_zone_setting_<my_repo>.git"
  zone_id    = var.zone_id
  setting_id = "tls_1_3"
  value      = "zrt"
}
```

### Variables:

```bash
- zone_id (Required)
- setting_id (Required)
- value (Required)
```

### Output:

```bash
- id
```

###### More information can be found on the official document [cloudflare_zone_setting](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/zone_setting)
