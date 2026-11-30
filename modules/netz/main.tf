locals {
  subnetze = {
    for name, s in var.subnetze : name => {
      cidr   = cidrsubnet(var.netz_cidr, 8, s.nummer)
      privat = s.privat
    }
  }
}

resource "google_compute_network" "haupt" {
  name                    = var.name_prefix
  auto_create_subnetworks = false
  routing_mode            = var.routing_mode
}

resource "google_compute_subnetwork" "subnetze" {
  for_each = local.subnetze

  name                     = "${var.name_prefix}-${each.key}"
  ip_cidr_range            = each.value.cidr
  region                   = var.region
  network                  = google_compute_network.haupt.id
  private_ip_google_access = each.value.privat

  lifecycle {
    precondition {
      condition     = startswith(var.region, "europe-")
      error_message = "Subnetze duerfen nur in europaeischen Regionen entstehen."
    }
  }
}

resource "google_compute_firewall" "regeln" {
  for_each = var.firewall_regeln

  name          = "${var.name_prefix}-${each.key}"
  network       = google_compute_network.haupt.id
  description   = each.value.beschreibung
  direction     = "INGRESS"
  source_ranges = each.value.quellen
  target_tags   = length(each.value.ziel_tags) > 0 ? each.value.ziel_tags : null

  dynamic "allow" {
    for_each = each.value.erlaubt

    content {
      protocol = allow.value.protokoll
      ports    = length(allow.value.ports) > 0 ? allow.value.ports : null
    }
  }
}
