resource "google_compute_instance" "nginx_vm" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone

  tags = ["allow-http"]

  metadata = {
  ssh-keys = "atlantis:${trimspace(file("/var/lib/atlantis/.ssh/id_ed25519.pub"))}"
}

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network = "default"

    access_config {}
  }
}