#!/bin/bash

# 1. Pedimos los colores al usuario
read -p "Introduce el color de fondo (en inglés, ej: red): " fondo
read -p "Introduce el color del texto (en inglés, ej: white): " texto
read -p "Introduce el texto del título: " titulo

# 2. Generamos el fichero index.html
echo "Generando web..."

cat > index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<style>
body {
  background-color: $fondo;
  color: $texto;
}
</style>
</head>
<body>
<h1>$titulo</h1>
<p>Esta es la versión 1.0 de la práctica.</p>
</body>
</html>
EOF

echo "Web generada en index.html"
