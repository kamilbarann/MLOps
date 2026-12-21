resource "aws_s3_bucket" "my_bucket" {
  bucket = "kamilbaran-lab10-aliases-us-east-1"
  tags = {
    Name = "my-bucket"
  }
}

resource "aws_s3_bucket" "my_bucket_us_west_2" {
  bucket   = "kamilbaran-lab10-aliases-us-west-2"
  provider = aws.us_west_2
  tags = {
    Name = "my-bucket"
  }
}
