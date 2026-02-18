
resource "google_service_account" "dataflow" {
  account_id = "dataflow-worker-sa"
}

resource "google_service_account" "function" {
  account_id = "cf-trigger-sa"
}

resource "google_project_iam_member" "df_roles" {
  for_each = toset([
    "roles/dataflow.worker",
    "roles/storage.objectAdmin",
    "roles/aiplatform.user",
    "roles/logging.logWriter"
  ])
  role   = each.value
  member = "serviceAccount:${google_service_account.dataflow.email}"
}

resource "google_project_iam_member" "fn_roles" {
  for_each = toset([
    "roles/dataflow.admin",
    "roles/storage.admin",
    "roles/pubsub.subscriber",
    "roles/logging.logWriter"
  ])
  role   = each.value
  member = "serviceAccount:${google_service_account.function.email}"
}

output "dataflow_sa" {
  value = google_service_account.dataflow.email
}

output "function_sa" {
  value = google_service_account.function.email
}
