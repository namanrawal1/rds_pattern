
output "rds_identifier" {
  value = aws_db_instance.this.identifier
}

output "rds_endpoint" {
  value = aws_db_instance.this.endpoint
}

output "rds_username" {
  value = aws_db_instance.this.username
}

output "allocated_storage" {
  value = aws_db_instance.this.allocated_storage
}

output "max_allocated_storage" {
  value = aws_db_instance.this.max_allocated_storage
}

output "storage_type" {
  value = aws_db_instance.this.storage_type
}
