# Aufgabenblatt 7: Kubernetes und Terraform

Dieses Repository enthält die Vorlagen für Aufgabenblatt 7 des Moduls Cloud Computing.

## Enthaltene Dateien

- `main.tf`: Terraform-Konfiguration für einen regionalen GKE-Autopilot-Cluster.
- `terraform.tfvars.example`: Beispiel für die persönlichen Terraform-Variablen.
- `flask.yaml`: Kubernetes-Manifest für Namespace, Deployment und Service.
- `JHub/`: Helm-Konfiguration und Anleitung für die optionale JupyterHub-Aufgabe.

## Verwendung

1. Kopieren Sie die Variablenvorlage und ersetzen Sie `abc` durch Ihr persönliches Kürzel:

   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Erzeugen Sie den Cluster:

   ```bash
   terraform init
   terraform fmt -check
   terraform validate
   terraform plan -out=tfplan
   terraform apply tfplan
   ```

3. Ersetzen Sie in `flask.yaml` alle Vorkommen von `<KUERZEL>` durch Ihr persönliches Kürzel. Stellen Sie danach die Anwendung bereit:

   ```bash
   kubectl apply -f flask.yaml
   kubectl rollout status deployment/myflask -n <KUERZEL>-blatt7
   ```

4. Löschen Sie den Cluster nach Abschluss wieder:

   ```bash
   terraform destroy
   ```

Die lokale Datei `terraform.tfvars`, Terraform-Zustände und Plandateien sind absichtlich nicht versioniert.

## Optionale JupyterHub-Aufgabe

Die Dateien im Verzeichnis `JHub/` werden erst verwendet, nachdem der GKE-Cluster erstellt wurde. Die Anleitung befindet sich in [JHub/README.md](JHub/README.md).
