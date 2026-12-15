locals {
  effective_admin_user = (
    var.admin_user_name == null ||
    trimspace(var.admin_user_name) == ""
  ) ? "admin_gekko" : trimspace(var.admin_user_name)

  environment_name = var.environment == null ? "" : lower(var.environment)

  effective_multi_az = contains(
    ["prod", "production"],
    local.environment_name
  ) ? true : var.multi_az
}

resource "aws_db_subnet_group" "this" {
  name       = "${var.instance_name}-subnet-group"
  subnet_ids = var.subnet_ids
}

resource "aws_db_instance" "this" {
  identifier = var.instance_name

  engine         = "postgres"
  engine_version = var.engine_version
  instance_class = var.instance_class
  multi_az = local.effective_multi_az

  username                    = local.effective_admin_user
  manage_master_user_password = true

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type

  storage_encrypted = true
  kms_key_id        = var.kms_key_arn

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = var.security_group_ids

  skip_final_snapshot = true
}
