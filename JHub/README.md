# Optionale Aufgabe: JupyterHub auf GKE

Dieses Verzeichnis enthält eine kleine, lokale JupyterHub-Installation für den in Aufgabenblatt 7 erzeugten GKE-Cluster. Die Installation verwendet Helm, ein vorgegebenes Single-User-Image und den `SharedPasswordAuthenticator`.

Die Installation ist nur für eine Lehr- und Testumgebung gedacht. Sie wird nicht über einen öffentlichen Ingress bereitgestellt, sondern ausschließlich über eine lokale Port-Weiterleitung erreicht.

## Voraussetzungen

- Der GKE-Cluster aus Aufgabe 1 läuft und `kubectl get nodes` funktioniert.
- Helm 3 oder neuer ist installiert: `helm version`.
- Sie befinden sich im Stammverzeichnis dieses Repositorys.

## Installation

1. Erstellen Sie eine private Konfiguration mit Ihrem eigenen Passwort:

   ```bash
   cp JHub/values-private.yaml.example JHub/values-private.yaml
   ```

   Ersetzen Sie in `JHub/values-private.yaml` den Platzhalter `<EIGENES_PASSWORT>` durch ein nicht leeres Passwort. Committen Sie diese Datei nicht.

2. Fügen Sie das offizielle JupyterHub-Helm-Repository hinzu und aktualisieren Sie den lokalen Index:

   ```bash
   helm repo add jupyterhub https://jupyterhub.github.io/helm-chart/
   helm repo update
   ```

3. Installieren Sie den Helm-Chart. Die Versionsangabe stellt sicher, dass das verwendete Beispiel-Image und die Chart-Version zusammenpassen:

   ```bash
   helm upgrade --cleanup-on-fail --install jhub jupyterhub/jupyterhub \
     --namespace jhub \
     --create-namespace \
     --version=4.3.5 \
     --values JHub/values.yaml \
     --values JHub/values-private.yaml \
     --timeout 10m
   ```

4. Warten Sie auf die Hub- und Proxy-Pods:

   ```bash
   kubectl get pods -n jhub --watch
   ```

   Beenden Sie die Anzeige mit `Strg + C`, wenn die Pods `hub` und `proxy` den Status `Running` haben.

5. Starten Sie eine lokale Port-Weiterleitung. Der Dienst bleibt damit auf Ihrem Rechner erreichbar und erhält keine öffentliche IP-Adresse:

   ```bash
   kubectl port-forward -n jhub service/proxy-public 8081:80
   ```

6. Öffnen Sie <http://localhost:8081> im Browser. Verwenden Sie einen beliebigen, nur aus Kleinbuchstaben und Ziffern bestehenden Benutzernamen sowie das zuvor gesetzte Passwort. Starten Sie anschließend einen Notebook-Server und erstellen Sie ein neues Python-Notebook.

## Beobachtung und Aufräumen

Beobachten Sie während der Nutzung die zusätzlichen Kubernetes-Pods:

```bash
kubectl get pods -n jhub
kubectl get events -n jhub --sort-by=.lastTimestamp
```

Beim Start eines Notebook-Servers erzeugt JupyterHub einen persönlichen Single-User-Pod. Nach 15 Minuten ohne Aktivität beendet der Idle Culler diesen Pod automatisch.

Löschen Sie nach Abschluss der Aufgabe den gesamten Helm-Release und den Namespace:

```bash
helm uninstall jhub --namespace jhub
kubectl delete namespace jhub
```
