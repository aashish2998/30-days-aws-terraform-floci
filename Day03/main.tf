resource "aws_s3_bucket" "example" {
  bucket = "aak47-tf-test-bucket"

  tags = {
    Name        = "My bucket_47"
    Environment = "Dev"
  }
}
