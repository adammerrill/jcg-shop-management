# infra/main.tf
terraform {
  required_providers {
    vercel = {
      source  = "vercel/vercel"
      version = "~> 3.0"
    }
  }
}

provider "vercel" {}

resource "vercel_project" "jcg_shop" {
  name      = "jcg-shop-management"
  framework = "nextjs"
  git_repository = {
    type = "github"
    repo = var.github_repo
  }
  install_command = "pnpm install"
  build_command   = "pnpm build"
}

resource "vercel_project_environment_variable" "jwt_secret" {
  project_id = vercel_project.jcg_shop.id
  key        = "JWT_SECRET"
  value      = var.jwt_secret
  target     = ["production"]
  sensitive  = true
}

output "project_url" {
  description = "The primary URL of the deployed Vercel project."
  value       = "https://${vercel_project.jcg_shop.name}.vercel.app"
}