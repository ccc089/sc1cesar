#!/bin/bash

# 1. Leemos la configuración del fichero config.txt
# Esto busca las variables en el archivo y las carga
source config.txt

# 2. Generamos el index.html incluyendo la imagen
echo "Leyendo configuración de fichero y generando web..."

cat > index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<style>
body {
  background-color: $FONDO;
  color: $TEXTO;
}
img {
  width: 300px;
}
</style>
</head>
<body>
<h1>$TITULO</h1>
<p>Esta es la versión 2.0 con lectura de fichero e imagen.</p>
<img src="foto.jpg" alt="Mi foto">
</body>
</html>
EOF

echo "Web regenerada correctamente."
