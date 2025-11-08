const express = require('express');
const app = express();

app.get('/', (req, res) => {
  res.status(200).send({ message: 'Hello World from Secure CI/CD!' });
});

if (require.main === module) {
  const port = process.env.PORT || 3000;
  app.listen(port, () => console.log(`Listening on ${port}`));
}

module.exports = app;
