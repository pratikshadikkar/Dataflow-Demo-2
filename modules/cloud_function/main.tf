resource "google_storage_bucket" "source" {
  name     = "${var.project_id}-cf-source"
  location = "US"
}

resource "google_storage_bucket_object" "zip" {
  name   = "function.zip"
  bucket = google_storage_bucket.source.name
  source = "${path.module}/function.zip"
}

resource "google_cloudfunctions2_function" "trigger" {
  name     = "start-dataflow"
  location = var.region

  build_config {
    runtime     = "python310"
    entry_point = "trigger_df"
    source {
      storage_source {
        bucket = google_storage_bucket.source.name
        object = google_storage_bucket_object.zip.name
      }
    }
  }

  service_config {
    service_account_email = var.service_acct
  }

  event_trigger {
    trigger_region = var.region
    pubsub_topic   = var.topic
    event_type     = "google.cloud.pubsub.topic.v1.messagePublished"
  }
}
