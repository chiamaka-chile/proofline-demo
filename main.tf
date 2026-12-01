resource "aws_s3_bucket" "demo" {

  bucket = "proofline-demo-test-bucket-12345"

  tags = {

    Name = "Proofline Demo"

  }

}

resource "aws_s3_bucket_public_access_block" "demo" {

  bucket = aws_s3_bucket.demo.id

  block_public_acls       = true

  block_public_policy     = true

  ignore_public_acls      = true

  restrict_public_buckets = true

}
