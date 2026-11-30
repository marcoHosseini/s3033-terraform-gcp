terraform {
  backend "gcs" {
    prefix = "s3033/ci-demo"
  }
}
