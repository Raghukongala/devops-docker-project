const express = require('express');
const os = require('os');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());

// Health check endpoint (used by Docker HEALTHCHECK & ALB)
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'healthy', uptime: process.uptime() });
});

// Main route
app.get('/', (req, res) => {
  res.json({
    message: 'Hello from Dockerized App!',
    hostname: os.hostname(),        // shows container ID when running in Docker
    environment: process.env.NODE_ENV || 'development',
    version: process.env.APP_VERSION || '1.0.0',
  });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
