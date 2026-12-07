# Sociograma · CEIP Alcázar y Serrano (Caudete)

Aplicación de orientación educativa: clima socioemocional de las aulas, agrupamientos (1º, 3º y 5º EP) y transición al IES.

**Abrir la app:** https://rosaortegamontoya.github.io/SOCIOGRAMA/

## Instalar en el ordenador con Chrome
1. Abre la dirección de arriba en Chrome.
2. Pulsa el icono **Instalar** (pantalla con flecha) a la derecha de la barra de direcciones, o menú ⋮ → **Transmitir, guardar y compartir → Instalar página como aplicación**.
3. Aparece el icono en el escritorio y en el menú Inicio. Funciona sin conexión.

## Emociómetro diario (tutoría)
En la tablet del aula: abrir la app → **Tutoría: emociómetro diario de mi aula** → cargar el archivo `.aula` que prepara orientación (pestaña Emociómetro) → crear la contraseña de tutoría. Cada día el alumnado toca su foto o su nombre y elige cómo se siente. La app avisa del alumnado con emociones negativas varios días seguidos o muy frecuentes, y de quien pide hablar. Los registros se envían a orientación en un archivo cifrado que solo ella puede abrir.

## Datos
Los datos **no se guardan en GitHub**: se guardan cifrados (AES-256) en el navegador de cada ordenador, con la contraseña de orientación. Para pasarlos a otro ordenador: *Copias y ajustes → Exportar copia cifrada* e importarla en el otro.

La carpeta `instalador-windows` contiene una alternativa sin internet (descargar ZIP → `Instalar.bat`).

## Actualizaciones
La app comprueba sola si hay una versión nueva (al abrirla, al volver a ella y cada hora) y muestra el aviso **«Hay una versión nueva · Actualizar ahora»**. Los datos no se pierden al actualizar. También se puede comprobar en *Copias y ajustes → Buscar actualizaciones*.

Para publicar una versión nueva hay que cambiar el número de versión en tres sitios a la vez: `APP_VERSION` en `index.html`, `VERSION` en `sw.js` y `version.json` (con la lista de novedades).
