terraform {
  required_version = "~> 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = var.regions[0]

  default_tags {
    tags = {
      Project = "lab10"
    }
  }
}

provider "aws" {
  alias  = "us_west_2"
  region = var.regions[1]

  default_tags {
    tags = {
      Project = "lab10"
    }
  }
}
