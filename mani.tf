provider "aws" {
    region = "ap-south-1"

}


resource "aws_s3_bucket" "demo-s3-day-4-bucket" {
  bucket = var.aws_s3_bucket_name
 region = var.aws_s3_bucket_region                   # Options: private, public-read, etc.


 tags = {
   Name        = "ExampleBucket"
   Environment = "Dev"
  }
}


resource "aws_s3_bucket_public_access_block" "site" {
  bucket = aws_s3_bucket.demo-s3-day-4-bucket.id
   block_public_acls = true
   block_public_policy = true
   restrict_public_buckets = true
   ignore_public_acls = true
  
 }


# Enable Versioning
resource "aws_s3_bucket_versioning" "example_versioning" {
 bucket = aws_s3_bucket.demo-s3-day-4-bucket.id


 versioning_configuration {
   status = "Enabled"  # Options: Enabled or Suspended
 }
}


# Enable Server-Side Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "example_encryption" {
 bucket = aws_s3_bucket.demo-s3-day-4-bucket.id


 rule {
   apply_server_side_encryption_by_default {
     sse_algorithm     = "AES256"  # or "aws:kms"
     # kms_master_key_id = "arn:aws:kms:region:acct-id:key/key-id"  # Uncomment if using KMS
   }
 }
}


data "aws_iam_policy_document" "bucket_policy" {
 statement {
   effect = "Allow"


   principals {
     type        = "CanonicalUser"
     identifiers = [aws_cloudfront_origin_access_identity.oai.s3_canonical_user_id]
   }


   actions = ["s3:GetObject"]


   resources = ["${aws_s3_bucket.demo-s3-day-4-bucket.arn}/*"]
 }
}


resource "aws_s3_bucket_policy" "allow_cf" {
 bucket = aws_s3_bucket.demo-s3-day-4-bucket.id
 policy = data.aws_iam_policy_document.bucket_policy.json
}




