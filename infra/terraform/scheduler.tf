resource "google_cloud_scheduler_job" "checks_dispatcher" {
  name        = "recgov-checks-dispatcher"
  description = "Enqueue due watch checks"
  schedule    = "* * * * *"
  time_zone   = "Etc/UTC"

  pubsub_target {
    topic_name = google_pubsub_topic.checks.id
    data       = base64encode("{\"type\":\"DISPATCH\"}")
  }
}