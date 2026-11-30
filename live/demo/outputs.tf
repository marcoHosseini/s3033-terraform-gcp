output "netz_id" {
  description = "ID des VPC-Netzes"
  value       = module.netz.netz_id
}

output "subnetz_cidrs" {
  description = "Name => Adressbereich aller Subnetze"
  value       = module.netz.subnetz_cidrs
}
