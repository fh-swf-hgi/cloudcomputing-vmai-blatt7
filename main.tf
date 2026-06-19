terraform {
  required_version = ">= 1.5.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "kuerzel" {
  type = string
}

provider "google" {
  project = var.project_id
  region  = var.region
}

resource "google_container_cluster" "blatt7" {
  name     = "${var.kuerzel}-blatt7"
  location = var.region

  enable_autopilot = true

  release_channel {
    channel = "REGULAR"
  }

  deletion_protection = false

  resource_labels = {
    course = "cloud-computing"
    sheet  = "blatt7"
    owner  = var.kuerzel
  }
}

output "cluster_name" {
  value = google_container_cluster.blatt7.name
}

output "cluster_location" {
  value = google_container_cluster.blatt7.location
}
