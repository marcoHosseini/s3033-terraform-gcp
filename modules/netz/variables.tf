variable "name_prefix" {
  description = "Anfang aller Ressourcennamen, zum Beispiel s3033-dev"
  type        = string
}

variable "region" {
  description = "Region der Subnetze"
  type        = string
}

variable "netz_cidr" {
  description = "Gesamter Adressbereich, aus dem die Subnetze geschnitten werden"
  type        = string

  validation {
    condition     = can(cidrhost(var.netz_cidr, 0))
    error_message = "netz_cidr muss ein gueltiger IPv4-Bereich sein, zum Beispiel 10.10.0.0/16."
  }
}

variable "subnetze" {
  description = "Subnetze: Name => Nummer des /24-Bereichs und privater Google-Zugriff"
  type = map(object({
    nummer = number
    privat = optional(bool, true)
  }))

  validation {
    condition     = alltrue([for s in var.subnetze : s.nummer >= 0 && s.nummer <= 255])
    error_message = "Jede nummer muss zwischen 0 und 255 liegen."
  }
}

variable "firewall_regeln" {
  description = "Eingehende Firewall-Regeln: Name => Quellen, Ziel-Tags, erlaubte Protokolle"
  type = map(object({
    beschreibung = string
    quellen      = list(string)
    ziel_tags    = optional(list(string), [])
    erlaubt = list(object({
      protokoll = string
      ports     = optional(list(string), [])
    }))
  }))
  default = {}
}

variable "routing_mode" {
  description = "REGIONAL oder GLOBAL"
  type        = string
  default     = "REGIONAL"

  validation {
    condition     = contains(["REGIONAL", "GLOBAL"], var.routing_mode)
    error_message = "routing_mode muss REGIONAL oder GLOBAL sein."
  }
}
