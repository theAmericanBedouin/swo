import http from 'http';
import { health } from './health.js';

const port = process.env.PORT ? Number(process.env.PORT) : 8080;

const server = http.createServer((req, res) => {
  if (req.url === '/health') {
    const body = JSON.stringify(health());
    res.writeHead(200, { 'content-type': 'application/json' });
    res.end(body);
  } else {
    res.writeHead(200, { 'content-type': 'text/plain' });
    res.end('worker up');
  }
});

server.listen(port, () => console.log(`worker listening on ${port}`));