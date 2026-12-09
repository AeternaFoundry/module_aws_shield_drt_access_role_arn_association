resource "aws_shield_drt_access_role_arn_association" "shield_drt_access_role_arn_associations" {
  for_each = var.shield_drt_access_role_arn_associations

  role_arn = each.value.role_arn

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

