module "storage" {
  source = "./modules/storage"
  project_id = var.project_id
  raw_bucket = var.raw_bucket
  emb_bucket = var.embedding_bucket
}

module "pubsub" {
  source = "./modules/pubsub"
  project_id = var.project_id
  topic_name = var.topic_name
}

module "service_accounts" {
  source = "./modules/service_accounts"
  project_id = var.project_id
}

module "dataflow" {
  source = "./modules/dataflow"
  project_id = var.project_id
  region = var.region
  template_path = var.dataflow_template_path
  worker_sa = module.service_accounts.dataflow_sa
  temp_bucket = module.storage.raw_bucket
}

module "cloud_function" {
  source = "./modules/cloud_function"
  project_id = var.project_id
  region = var.region
  topic = module.pubsub.topic
  template = var.dataflow_template_path
  service_acct = module.service_accounts.function_sa
}
