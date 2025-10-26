# Compute Engine Setup Commands

# 1. Create VM instance
gcloud compute instances create relayer-vm \
  --zone=us-central1-a \
  --machine-type=e2-micro \
  --image-family=ubuntu-2004-lts \
  --image-project=ubuntu-os-cloud \
  --boot-disk-size=20GB \
  --tags=http-server,https-server

# 2. Create firewall rule
gcloud compute firewall-rules create allow-relayer \
  --allow tcp:8080,tcp:80,tcp:443 \
  --source-ranges 0.0.0.0/0 \
  --target-tags http-server

# 3. SSH into the instance
gcloud compute ssh relayer-vm --zone=us-central1-a
