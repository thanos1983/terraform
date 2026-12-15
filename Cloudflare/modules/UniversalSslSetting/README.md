# Provides a Cloudflare Universal SSL Settings Resource

## Sample of use:

```bash
module "cloudflare_universal_ssl_setting_<project>" {
  source  = "git::https://example.com/cloudflare_account_<my_repo>.git"
  zone_id = "023e105f4ecef8ad9ca31a8372d0c353"
  enabled = true
}
```

### Variables:

```bash
- zone_id (Required)
- enabled (Optional)
```

### Output:

```bash
- id
```

###### More information can be found on the official document [cloudflare_universal_ssl_setting](https://registry.terraform.io/providers/cloudflare/cloudflare/latest/docs/resources/universal_ssl_setting)