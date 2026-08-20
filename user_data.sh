#!/bin/bash

set -e

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

cat <<HTML > /var/www/html/index.html
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>HUG Lagos/Ibadan Terraform Challenge</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
    }
    .container {
      text-align: center;
      padding: 2rem;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 10px;
      backdrop-filter: blur(10px);
    }
    h1 { margin-bottom: 1rem; }
    .timestamp { font-size: 0.9em; opacity: 0.8; }
  </style>
</head>
<body>
  <div class="container">
    <h1>Ezra Samuel</h1>
    <p>HUG Lagos/Ibadan Terraform Challenge</p>
    <p class="timestamp">Successfully deployed on Azure - 19/08/2026</p>
  </div>
</body>
</html>
HTML
