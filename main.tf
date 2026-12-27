terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_kms_key" "s3_key" {
  description             = "KMS key for tfr-demo S3 bucket"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Owner = "nithish"
  }
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "tfr-demo-nithish-pass-test-2026"

  tags = {
    Owner = "nithish"
  }
}

resource "aws_s3_bucket_public_access_block" "demo_public_access" {
  bucket                  = aws_s3_bucket.demo_bucket.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_server_side_encryption_configuration" "demo_encryption" {
  bucket = aws_s3_bucket.demo_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.s3_key.arn
    }
  }
}

resource "aws_s3_bucket_versioning" "demo_versioning" {
  bucket = aws_s3_bucket.demo_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket" "agent_loop_test" {
  bucket = "tfr-demo-nithish-agent-test-2026"
}
