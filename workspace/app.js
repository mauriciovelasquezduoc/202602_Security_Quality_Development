// App simple para arrancar dentro del contenedor ia-lab.
// Ejecutar:  node app.js   (desde /workspace)
// Abrir en el navegador: http://localhost:3000
const http = require('http');

const PORT = 3000;
const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
  res.end(
    '<h1>Hola desde ia-lab - ISY1102</h1>' +
    '<p>App simple andando dentro del contenedor (Node.js ' + process.version + ').</p>' +
    '<p>Ahora podés usar <b>opencode</b> para modificarla o construir tu caso.</p>'
  );
});

server.listen(PORT, '0.0.0.0', () => {
  console.log('Aplicacion escuchando en http://localhost:' + PORT);
});
