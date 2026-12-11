variable "aws_region" {
  description = "LocalStack emulated region."
  type        = string
  default     = "us-east-1"
}

variable "localstack_endpoint" {
  description = "LocalStack endpoint only; must not point at real AWS."
  type        = string
  default     = "http://localhost:4566"

  validation {
    condition     = can(regex("^https?://(localhost|127\\.0\\.0\\.1)(:[0-9]+)?$", var.localstack_endpoint))
    error_message = "localstack_endpoint must be localhost or 127.0.0.1 to avoid real AWS usage."
  }
}

variable "ami_id" {
  description = "AMI registered in the LocalStack EC2 emulator."
  type        = string
  default     = "ami-df5de72bdb3b"
}

variable "instance_type" {
  description = "Emulated EC2 instance type."
  type        = string
  default     = "t2.micro"
}
