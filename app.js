const express = require('express');
const app = express();
const PORT = process.env.PORT || 8080;

app.get('/', (req, res) => {
  res.send('<h1>Hello from the Docker Container on Azure!</h1><p>Deployment successful via Azure DevOps pipeline.</p>');
});

app.listen(PORT, () => {
  console.log(`App running on port ${PORT}`);
});