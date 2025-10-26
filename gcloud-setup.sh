# Google Cloud Setup Commands
# Run these after installing gcloud CLI

# 1. Login to Google Cloud
gcloud auth login

# 2. Create a new project (replace YOUR_PROJECT_ID)
gcloud projects create YOUR_PROJECT_ID --name="OpenZeppelin Relayer"

# 3. Set the project
gcloud config set project YOUR_PROJECT_ID

# 4. Enable required APIs
gcloud services enable run.googleapis.com
gcloud services enable cloudbuild.googleapis.com
gcloud services enable redis.googleapis.com

# 5. Set default region
gcloud config set run/region us-central1
