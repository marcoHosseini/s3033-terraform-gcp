variable "project_id" {
  description = "ID des Google-Cloud-Projekts (kommt in der Pipeline aus TF_VAR_project_id)"
  type        = string
}

variable "region" {
  description = "Region der Subnetze"
  type        = string
  default     = "europe-west3"
}
