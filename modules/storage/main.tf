
resource "google_storage_bucket" "raw" {
  name     = var.raw_bucket
  location = "US"
}

resource "google_storage_bucket" "emb" {
  name     = var.emb_bucket
  location = "US"
}

output "raw_bucket" {
  value = google_storage_bucket.raw.name
}
