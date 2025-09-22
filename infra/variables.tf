# infra/variables.tf

variable "github_repo" {
  description = "The GitHub repository in 'owner/repo' format."
  type        = string
}

variable "jwt_secret" {
  description = "A strong, random secret for signing JWTs."
  type        = string
  sensitive   = true # <-- IMPORTANT: Prevents the value from being shown in logs
  # No default value for secrets!
}