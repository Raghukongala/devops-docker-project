<<<<<<< HEAD
# 🐳 Dockerized Node.js App — DevOps Project

A production-ready Dockerized Node.js app with multi-stage build, health checks,
Docker Compose, Nginx reverse proxy, and GitHub Actions CI/CD to push to Docker Hub.

---

## 📁 Project Structure

```
devops-docker-project/
├── app/
│   ├── index.js            # Node.js Express app
│   └── package.json
├── nginx/
│   └── nginx.conf          # Nginx reverse proxy config
├── .github/
│   └── workflows/
│       └── docker-build-push.yml   # CI/CD pipeline
├── Dockerfile              # Multi-stage build
├── docker-compose.yml      # Local dev + prod setup
├── .dockerignore
└── README.md
```

---

## 🚀 Step-by-Step: Dockerize & Push to Docker Hub

### 1. Build the Docker Image locally
```bash
docker build -t raghukongala/devops-app:latest .
```

### 2. Run the container locally
```bash
docker run -d \
  --name devops-app \
  -p 3000:3000 \
  -e NODE_ENV=production \
  raghukongala/devops-app:latest
```

### 3. Test it
```bash
curl http://localhost:3000/
curl http://localhost:3000/health
```

### 4. Check container health
```bash
docker ps                         # check STATUS column
docker inspect devops-app | grep -A5 Health
docker logs devops-app
```

---

## 🐳 Docker Hub Push (Manual)

```bash
# Login to Docker Hub
docker login

# Tag the image (if not already tagged)
docker tag devops-app:latest raghukongala/devops-app:latest

# Push to Docker Hub
docker push raghukongala/devops-app:latest

# Push with a version tag too
docker tag devops-app:latest raghukongala/devops-app:v1.0.0
docker push raghukongala/devops-app:v1.0.0
```

---

## 🔄 Docker Compose (Local)

```bash
# Start all services
docker compose up -d

# View logs
docker compose logs -f

# Stop
docker compose down

# Rebuild after code changes
docker compose up -d --build
```

---

## ⚙️ GitHub Actions CI/CD Setup

1. Go to your GitHub repo → **Settings → Secrets and variables → Actions**
2. Add these secrets:
   - `DOCKER_HUB_USERNAME` → your Docker Hub username
   - `DOCKER_HUB_TOKEN` → Docker Hub Access Token (not password!)
     - Generate at: hub.docker.com → Account Settings → Security → New Access Token
3. Push to `main` branch → pipeline auto triggers → image pushed to Docker Hub

---

## 🏷️ Image Tags Strategy

| Tag | When | Use case |
|-----|------|----------|
| `latest` | Every push to main | Default pull |
| `v1.0.0` | Manual release tag | Production pinning |
| `abc1234` (git SHA) | Every push | Traceability/rollback |

---

## ☁️ Next Steps (AWS)

After pushing to Docker Hub, you can pull this image in:

| Service | How |
|---------|-----|
| **ECS Fargate** | Use image URI in Task Definition |
| **EC2** | `docker pull raghukongala/devops-app:latest` |
| **EKS** | Reference in Kubernetes Deployment manifest |
| **ECR** | Re-tag and push to private ECR registry |
=======
# devops-docker-project
>>>>>>> e9ce0f4bc5113df91b5bfd192f8853d1e3794563
