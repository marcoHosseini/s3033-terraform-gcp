# s3033-terraform-gcp

Beispiel-Repository fuer das Seminar S3033 „Terraform – Infrastructure as Code“.

- `modules/netz/` – Modul fuer ein VPC-Netz mit Subnetzen und Firewall-Regeln (Google Cloud)
- `live/demo/` – ruft das Modul auf; diesen Stand baut die Pipeline
- `.github/workflows/terraform.yml` – Pipeline: Pruefen → Plan als Kommentar im Pull Request → Apply nach Freigabe

Die Pipeline meldet sich ueber Workload Identity Federation bei Google Cloud an. Im Repository liegt kein Schluessel.

## Uebung im Seminar (ohne GitHub-Konto)

```bash
git clone https://github.com/marcoHosseini/s3033-terraform-gcp.git
cd s3033-terraform-gcp
git switch uebung-ci
terraform fmt -check -recursive -diff
terraform -chdir=live/demo init -backend=false
terraform -chdir=live/demo validate
```

## Selbst ausprobieren (mit eigenem GitHub-Konto)

1. Repository forken.
2. Im eigenen Google-Cloud-Projekt einen Bucket fuer den State, einen Service Account und Workload Identity Federation fuer das eigene Repository einrichten.
3. Im Fork unter Settings → Secrets and variables → Actions → Variables anlegen: `GCP_PROJECT_ID`, `GCP_SERVICE_ACCOUNT`, `TF_STATE_BUCKET`, `GCP_WIF_PROVIDER`.
4. Unter Settings → Environments die Umgebung `produktion` mit Pflicht-Freigabe anlegen.
