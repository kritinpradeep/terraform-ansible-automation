output "vm_name" {
  value = google_compute_instance.nginx_vm.name
}

output "vm_external_ip" {
  value = google_compute_instance.nginx_vm.network_interface[0].access_config[0].nat_ip
}

output "vm_zone" {
  value = google_compute_instance.nginx_vm.zone
}
