resource "google_secret_manager_secret" "twilio_auth_token" {
  secret_id  = "TWILIO_AUTH_TOKEN"
  replication { 
    automatic = true 
  }
}

resource "google_secret_manager_secret" "supabase_service_role_key" {
  secret_id  = "SUPABASE_SERVICE_ROLE_KEY"
  replication { 
    automatic = true 
  }
}