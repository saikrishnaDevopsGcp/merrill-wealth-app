const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

// Health Check Endpoint for Kubernetes Liveness/Readiness Probes
app.get('/healthz', (req, res) => {
    res.status(200).json({ status: "UP", timestamp: new Date() });
});

// Main Wealth Management API Endpoint
app.get('/api/v1/wealth/summary', (req, res) => {
    res.json({
        platform: "Merrill Private Wealth Management",
        institution: "Bank of America",
        environment: "Production-GKE",
        message: "Welcome Sai Krishna! Secure connection established successfully."
    });
});

app.listen(PORT, () => {
    console.log(`Banking API service is running on port ${PORT}`);
});
