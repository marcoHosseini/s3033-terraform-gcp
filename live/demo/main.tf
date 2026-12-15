module "netz" {
  source = "../../modules/netz"

  name_prefix = "s3033-ci"
  region      = var.region
  netz_cidr   = "10.50.0.0/16"

  subnetze = {
    web   = { nummer = 1, privat = false }
    app   = { nummer = 2 }
    daten = { nummer = 3 }
  }
}
