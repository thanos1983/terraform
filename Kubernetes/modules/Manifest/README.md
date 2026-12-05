# Represents one Kubernetes resource by supplying a manifest attribute

## Sample of use:

```bash
module "manifest_<project>" {
  source    = "git::https://example.com/manifest_<my_repo>.git"
  manifest = {
    apiVersion = "v1"
    kind       = "ConfigMap"
    metadata = {
      name      = "test-config"
      namespace = "default"
    }
    data = {
      foo = "bar"
    } 
  }
}
```

### Variables:

```bash
- manifest (Required)
- computed_fields (Optional)
- timeouts (Optional)
- wait (Optional)
```

### Output:

```bash
- id
- object
```

###### More information can be found on the official document [manifest](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs/resources/manifest#manifest-1)
