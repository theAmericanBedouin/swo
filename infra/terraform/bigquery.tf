resource "google_bigquery_dataset" "raw" {
  dataset_id  = "recgov_raw"
  location    = var.location
}

resource "google_bigquery_dataset" "core" {
  dataset_id  = "recgov_core"
  location    = var.location
}

resource "google_bigquery_dataset" "agg" {
  dataset_id  = "recgov_agg"
  location    = var.location
}

resource "google_bigquery_dataset" "adm" {
  dataset_id  = "recgov_adm"
  location    = var.location
}