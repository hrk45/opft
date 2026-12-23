resource "aws_s3_bucket" "opf_bucket" {
    bucket = "opf-terraform-state-bucket-unique-12365"
    tags = {
        Name = "opf_bucket"
    }
  
}
resource "aws_s3_bucket_versioning" "opf_bucket_versioning"{
    bucket = aws_s3_bucket.opf_bucket.id
    versioning_configuration {
        status = "Enabled"
    }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "opf_bucket_encryption" {
    bucket = aws_s3_bucket.opf_bucket.id

    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm = "AES256"
        }
    }
}
resource "aws_s3_bucket_public_access_block" "opf_bucket_public_access_block" {
    bucket = aws_s3_bucket.opf_bucket.id

    block_public_acls       = true
    block_public_policy     = true
    ignore_public_acls      = true
    restrict_public_buckets = true
}
