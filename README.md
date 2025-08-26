# Rec.gov Availability — Monorepo Skeleton (M1)

## Prereqs
- Node >= 20, pnpm 9
- Terraform >= 1.6
- gcloud auth configured (or GitHub Actions with `GCP_CREDENTIALS_JSON`)

## Install
```bash
pnpm install
```

## Local dev
```bash
pnpm dev
# web: http://localhost:3000
# worker: http://localhost:8080/health (run separately: `pnpm --filter worker start` after build)
```

## Typecheck / Lint / Test
```bash
pnpm typecheck && pnpm lint && pnpm test
```

## Terraform (preview)
```bash
cd infra/terraform
terraform init -backend=false
terraform plan -var="project_id=YOUR_PROJECT" -var="region=us-central1"
```

## Supabase
Ensure supabase project exists; apply SQL in supabase/migrations via supabase CLI or dashboard.