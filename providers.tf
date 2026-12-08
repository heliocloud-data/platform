terraform {
  required_providers {
    # Temporary security constraints per HCSEC-2026-64.
    # Limit providers to the latest releases preceding the
    # December 5, 2026 HashiCorp CI/CD security incident.
    # Remove upper bounds once HashiCorp confirms remediation.
    # hashcorp/aws 6.75.0 released Dec 3, 2026
    # hashicorp/random 3.9.1 released Sep 11, 2026

    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.28.0, <= 6.75.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0, <= 3.9.1"
    }
  }
}
