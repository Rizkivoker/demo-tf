# Mengkonfigurasi Provider Google Cloud
provider "google" {
  project     = "Task Wawasan Global TIK bersama kak Hanif Ali" 
  region      = "us-central1"
  zone        = "us-central1-a"
}

# Mendefinisikan VM Baru 
resource "google_compute_instance" "vm_debian_task" {
  name         = "vm-debian-12-task"
  machine_type = "e2-micro"      # Sesuai poin 1.a (e2-micro)
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12" # Sesuai poin 1.b (Debian 12)
    }
  }

  network_interface {
    # Menggunakan network 'default' bawaan GCP
    network = "default" 
    
    # access_config
    access_config {
    }
  }
}