provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Environment = "staging"
      ManagedBy   = "terraform"
      Project     = "devradar"
    }
  }
}

locals {
  name_prefix = "devradar-staging"
}

# Infrastructure modules will be wired here after networking, state backend,
# budget and security requirements are approved.
