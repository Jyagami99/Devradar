variable "aws_region" {
  description = "AWS region for the staging environment."
  type        = string
  default     = "sa-east-1"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "staging"
}
