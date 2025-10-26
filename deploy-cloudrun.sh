# Cloud Run Deployment Script
# Run this after setting up gcloud CLI

# 1. Build and push Docker image
gcloud builds submit --tag gcr.io/YOUR_PROJECT_ID/openzeppelin-relayer

# 2. Create Redis instance (Cloud Memorystore)
gcloud redis instances create relayer-redis \
  --size=1 \
  --region=us-central1 \
  --redis-version=redis_6_x

# 3. Deploy to Cloud Run
gcloud run deploy openzeppelin-relayer \
  --image gcr.io/YOUR_PROJECT_ID/openzeppelin-relayer \
  --platform managed \
  --region us-central1 \
  --allow-unauthenticated \
  --port 8080 \
  --memory 1Gi \
  --cpu 1 \
  --timeout 900 \
  --set-env-vars "API_KEY=cardify-relayer-production-1234567890abcdefghijklmnopqrstuvwxyz" \
  --set-env-vars "KEYSTORE_PASSPHRASE=test" \
  --set-env-vars "RELAYER_NETWORK=base-sepolia" \
  --set-env-vars "RELAYER_RPC_URL=https://sepolia.base.org" \
  --set-env-vars "WEBHOOK_SIGNING_KEY=cardify-relay-webhook-1234567890abcdefghijklmnopqrstuvwxyz1234567890abcdefghijklmnopqrstuvwxyz"

# 4. Get the service URL
gcloud run services describe openzeppelin-relayer --region=us-central1 --format="value(status.url)"
