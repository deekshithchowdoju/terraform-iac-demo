resource "aws_s3_bucket" "deekshith_bucket" {
  bucket = "deekshith-iac-demo"
  tags = {
    Owner         = "DeekshithC"
    Environment   = "Dev"
    Compliance    = "ChowNow-GoldenRules"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "bucket_encryption" {
  bucket = aws_s3_bucket.deekshith_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
