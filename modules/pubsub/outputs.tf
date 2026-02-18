output "topic_name" {
  value = google_pubsub_topic.upload_topic.name
}

output "subscription_name" {
  value = google_pubsub_subscription.upload_subscription.name
}