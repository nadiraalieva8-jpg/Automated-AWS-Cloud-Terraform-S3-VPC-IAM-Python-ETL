terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"
}

resource "aws_s3_bucket" "cbu_rates_bucket" {
  bucket = "nodira-cbu-exchange-rates-datalake-2026"

  tags = {
    Project     = "CBU Exchange Rates Pipeline"
    Environment = "Production"
  }
}

resource "aws_s3_bucket_public_access_block" "cbu_bucket_security" {
  bucket = aws_s3_bucket.cbu_rates_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_vpc" "cbu_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "cbu-etl-vpc"
  }
}

resource "aws_iam_role" "cbu_etl_role" {
  name = "cbu_etl_s3_writer_role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "amazonaws.com"
        }
      }
    ]
  })
}
