variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "name" {
  type    = string
  default = "vdi-dcv"
}

variable "instance_type" {
  type    = string
  default = "t3a.large"
}

variable "root_volume_gb" {
  type    = number
  default = 25
}

variable "allowed_cidr" {
  description = "Tu IP publica en CIDR, ej: 203.0.113.10/32"
  type        = string
}

variable "key_name" {
  description = "Nombre del Key Pair existente en AWS (para SSH)."
  type        = string
}
