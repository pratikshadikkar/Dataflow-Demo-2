resource "google_pubsub_topic" "upload_topic" {
  name = var.topic_name
}

resource "google_pubsub_subscription" "upload_subscription" {
  name  = "${var.topic_name}-sub"
  topic = google_pubsub_topic.upload_topic.name

  ack_deadline_seconds = 60
}