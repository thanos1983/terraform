resource "kubernetes_manifest" "manifest" {
  manifest = var.manifest
  computed_fields = var.computed_fields

  dynamic "timeouts" {
    for_each = var.timeouts_block[*]
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }

  dynamic "wait" {
    for_each = var.wait_block[*]
    content {
      dynamic "conditions" {
        for_each = wait.value.conditions_blocks
        content {
          status = conditions.value.status
          type   = conditions.value.type
        }
      }
      dynamic "fields" {
        for_each = wait.value.field_blocks
        content {
          key        = fields.value.key
          value      = fields.value.value
          value_type = fields.value.value_type
        }
      }
    }
  }
}
