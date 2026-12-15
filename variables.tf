
variable "instance_name" {
  description = "RDS instance identifier"
  type        = string
}

variable "engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "15.20"
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "admin_user_name" {
  description = "Admin username. Defaults to admin_gekko when null or empty."
  type        = string
  default     = null
}

variable "allocated_storage" {
  description = "Initial RDS storage in GB"
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum storage autoscaling limit in GB"
  type        = number
  default     = 3072
}

variable "storage_type" {
  description = "RDS storage type"
  type        = string
  default     = "gp3"
}

variable "subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "security_group_ids" {
  description = "RDS security group IDs"
  type        = list(string)
}

variable "kms_key_arn" {
  description = "KMS key ARN for storage encryption"
  type        = string
  default     = null
}
variable "environment" {
  type    = string
  default = null
}

variable "multi_az" {
  type    = bool
  default = false
}