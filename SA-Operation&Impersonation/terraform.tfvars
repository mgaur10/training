student_id_email     = "YOUR_EMAIL@example.com"
project_id           = "YOUR_PROJECT_ID"
service_account_name = "cepf-viewer"
vpc_network_name     = "cepf-vpc"
vm_name              = "cepf-vm"
region               = "us-west1"
zone                 = "us-west1-c"
subnet               = "cepf-vpc-subnet"

/*
gcp_primary_region = "us-central1"
gcp_primary_zone   = "us-central1-b"
# NOTE: Make sure path matches locations where the following files are located
provider_credentials = "/path of SA/YOUR_SA_KEY.json"
service_account      = "YOUR_SERVICE_ACCOUNT@YOUR_PROJECT_ID.iam.gserviceaccount.com"
avro_condition       = "/[path of src directory]/src/Condition_avro"
avro_encounter       = "/[path of src directory]/src/Encounter_avro"
avro_observation     = "/[path of src directory]/src/Observation_avro"
avro_patient         = "/[path of src directory]/src/Patient_avro"

# DO NOT Change These Variables
sa_borg = "serviceAccount:YOUR_SYSTEM_SA@system.gserviceaccount.com"
gcp_service_list = [
  "cloudresourcemanager.googleapis.com",
  "containerscanning.googleapis.com",
  "iam.googleapis.com",
  "containerregistry.googleapis.com",
  "bigquery.googleapis.com",
  "compute.googleapis.com",
  "storage-component.googleapis.com",
  "dataflow.googleapis.com",
  "artifactregistry.googleapis.com",
  "notebooks.googleapis.com",
  "aiplatform.googleapis.com",
  "healthcare.googleapis.com",
  "stackdriver.googleapis.com",
  "cloudprofiler.googleapis.com",
  "cloudtrace.googleapis.com",
  "pubsub.googleapis.com"
]
*/
