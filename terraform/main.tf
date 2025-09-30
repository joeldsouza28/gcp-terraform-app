terraform {
  backend "gcs" {
    bucket = "terraform-joel-bucket"
    prefix = "terraform/state"
  }
  required_version = "1.13.3"
}


provider "google" {
  project = var.project_id
  region  = var.region
}


resource "google_compute_network" "vpc_network" {
  name = "devops-network"
}

resource "google_compute_subnetwork" "subnet" {
  name          = "devops-subnet"
  ip_cidr_range = "10.0.0.0/16"
  region        = var.region
  network       = google_compute_network.vpc_network.id
}


resource "google_compute_firewall" "allow_ssh_http" {
  name    = "allow-http-ssh"
  network = google_compute_network.vpc_network.id
  allow {
    protocol = "tcp"
    ports    = ["22", "80", "8000"]
  }

  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_instance" "app_vm" {
  name         = "fastapi-app-vm"
  machine_type = "e2-micro"
  zone         = "${var.region}-a"
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {

    }
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y docker.io git
    systemctl start docker
    systemctl enable docker

    # Pull and run your app container (replace with your Docker Hub repo)
    docker run -d -p 80:8000 joelreuben/gcp-fastapi-app:latest
  EOT
}


output "app_ip" {
  value = google_compute_instance.app_vm.network_interface[0].access_config[0].nat_ip
}
