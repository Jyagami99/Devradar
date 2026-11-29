# Staging environment

This folder is the staging root module. Configure remote state (S3 + DynamoDB lock or an approved Terraform backend) before applying in a shared account.

The initial scaffold intentionally defines only the environment contract. Network, RDS, ECS, ALB, IAM and observability modules will be added in dedicated infrastructure milestones. Do not run `terraform apply` until account, region, budget, CIDR plan and state backend have been reviewed.
