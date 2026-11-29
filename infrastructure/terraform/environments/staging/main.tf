provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project = "devradar"
      Environment = "staging"
      ManagedBy = "terraform"
    }
  }
}

locals {
  name_prefix = "devradar-staging"
}

# Infrastructure modules will be wired here after networking, state backend,
# budget and security requirements are approved.
