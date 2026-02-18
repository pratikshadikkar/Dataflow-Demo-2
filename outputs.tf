output "raw_bucket_name" {
  value = module.storage.raw_bucket_name
}

output "embedding_bucket_name" {
  value = module.storage.embedding_bucket_name
}

output "pubsub_topic" {
  value = module.pubsub.topic_name
}

output "cloud_function_name" {
  value = module.cloud_function.function_name
}

output "dataflow_service_account" {
  value = module.service_accounts.dataflow_sa_email
}

output "function_service_account" {
  value = module.service_accounts.function_sa_email
}