import base64, json, subprocess, os

TEMPLATE = os.environ["TEMPLATE"]

def trigger_df(event, context):
    message = json.loads(base64.b64decode(event["data"]).decode())
    input_file = message["name"]

    subprocess.run([
        "gcloud","dataflow","flex-template","run","job-"+input_file.replace("/","-"),
        "--template-file-gcs-location", TEMPLATE,
        "--region","us-central1",
        "--parameters",
        f"input=gs://{message['bucket']}/{input_file},output=gs://EMBED_BUCKET/result"
    ])
