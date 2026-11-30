output "netz_id" {
  description = "ID des VPC-Netzes"
  value       = google_compute_network.haupt.id
}

output "netz_name" {
  description = "Name des VPC-Netzes"
  value       = google_compute_network.haupt.name
}

output "subnetz_cidrs" {
  description = "Name => Adressbereich aller Subnetze"
  value       = { for name, s in google_compute_subnetwork.subnetze : name => s.ip_cidr_range }
}

output "subnetz_ids" {
  description = "Name => ID aller Subnetze"
  value       = { for name, s in google_compute_subnetwork.subnetze : name => s.id }
}
