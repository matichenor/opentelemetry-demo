terraform {
  required_version = ">= 1.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      "service.name"                = "opentelemetry-demo"
      "service.namespace"           = "otel-demo"
      "deployment.environment.name" = "production"
      "cloud.provider"              = "aws"
      "cloud.platform"              = "aws_eks"
      "cloud.region"                = var.region
    }
  }
}
