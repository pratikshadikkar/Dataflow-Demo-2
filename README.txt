PROJECT: GCS → Pub/Sub → Cloud Function → Dataflow → Embeddings → Vector Search

--------------------------------------------------
OVERVIEW
--------------------------------------------------
This Terraform project deploys a complete event-driven
document embedding pipeline on Google Cloud.

Flow:

1. File uploaded to RAW bucket
2. Pub/Sub notification fires
3. Cloud Function triggered
4. Function launches Dataflow Flex job
5. Dataflow extracts text + generates embeddings
6. Output stored in embedding bucket
7. Ready for Vector Search indexing

--------------------------------------------------
REQUIRED BEFORE DEPLOY
--------------------------------------------------

Install:
- Terraform >= 1.5
- gcloud CLI
- Docker

Authenticate:
gcloud auth login
gcloud config set project YOUR_PROJECT_ID

Enable APIs:
gcloud services enable \
 dataflow.googleapis.com \
 cloudfunctions.googleapis.com \
 artifactregistry.googleapis.com \
 pubsub.googleapis.com \
 storage.googleapis.com \
 aiplatform.googleapis.com \
 cloudbuild.googleapis.com

--------------------------------------------------
SET VARIABLES
--------------------------------------------------

Edit terraform.tfvars:

project_id = "your-project"
region     = "us-central1"

raw_bucket       = "raw-upload-bucket"
embedding_bucket = "embedding-output-bucket"

dataflow_template_path = "gs://BUCKET/templates/embedding.json"

--------------------------------------------------
ZIP CLOUD FUNCTION
--------------------------------------------------

cd modules/cloud_function
zip function.zip main.py

--------------------------------------------------
DEPLOY
--------------------------------------------------

terraform init
terraform apply

--------------------------------------------------
BUILD DATAFLOW TEMPLATE
--------------------------------------------------

Build container:

docker build -t gcr.io/PROJECT/embedding-pipeline .

Push:

docker push gcr.io/PROJECT/embedding-pipeline

Build template:

gcloud dataflow flex-template build \
 gs://BUCKET/templates/embedding.json \
 --image gcr.io/PROJECT/embedding-pipeline \
 --sdk-language PYTHON

--------------------------------------------------
TEST PIPELINE
--------------------------------------------------

Upload file:

gsutil cp sample.pdf gs://RAW_BUCKET/

Pipeline triggers automatically.

--------------------------------------------------
MODULE STRUCTURE
--------------------------------------------------

modules/
 ├── storage
 ├── pubsub
 ├── service_accounts
 ├── cloud_function
 └── dataflow

--------------------------------------------------
COMMON ERRORS
--------------------------------------------------

Permission denied pushing image
→ grant Artifact Registry Writer to Cloud Build SA

Function not triggering
→ check Pub/Sub notification exists

Dataflow fails
→ verify template path + SA permissions

--------------------------------------------------
AUTHOR NOTES
--------------------------------------------------

This deployment is production-ready architecture:

event-driven
scalable
fully managed
secure IAM separation