# Imagen del Sistema de Matricula.
#
# La aplicacion es estatica -HTML, CSS y JavaScript sin servidor-, de modo que
# la imagen final solo necesita un servidor web. Aun asi se construye en dos
# etapas, y no por costumbre: la primera ejecuta las validaciones del proyecto
# y la segunda depende de su resultado. Si las pruebas fallan, la imagen no
# llega a construirse.

# --------------------------------------------------------------------------
# Etapa 1: validacion
# --------------------------------------------------------------------------
FROM node:20-alpine AS validacion

WORKDIR /proyecto

# Las dependencias se copian aparte para que Docker reutilice la capa mientras
# package-lock.json no cambie, que es casi siempre.
COPY package.json package-lock.json ./
RUN npm ci

COPY index.html ./
COPY css/ ./css/
COPY js/ ./js/
COPY tests/ ./tests/

# El propio Dockerfile entra en la etapa de validacion porque una de las
# comprobaciones de estructura lo lee: verifica que la imagen copie todos los
# directorios que index.html referencia.
COPY Dockerfile ./

# Sintaxis de los modulos, estructura del proyecto y pruebas automatizadas.
RUN npm run verificar

# Marca que la etapa siguiente copia: es lo que encadena las dos y hace que un
# fallo de las validaciones detenga la construccion de la imagen.
RUN date -u '+Validado el %d/%m/%Y a las %H:%M UTC' > /proyecto/VALIDACION.txt

# --------------------------------------------------------------------------
# Etapa 2: servidor
# --------------------------------------------------------------------------
FROM nginx:1.27-alpine AS servidor

LABEL org.opencontainers.image.title="Sistema de Matricula"
LABEL org.opencontainers.image.description="Aplicacion web para el registro y consulta de matriculas por ciclo academico"
LABEL org.opencontainers.image.source="https://github.com/Rodrigo2326/sistema-matricula"
LABEL org.opencontainers.image.licenses="UNLICENSED"

COPY nginx.conf /etc/nginx/conf.d/default.conf

# Solo lo que la aplicacion necesita para funcionar: ni dependencias de prueba
# ni documentacion interna.
COPY index.html /usr/share/nginx/html/
COPY css/ /usr/share/nginx/html/css/
COPY js/ /usr/share/nginx/html/js/

# El comprobante de que las validaciones pasaron viaja dentro de la imagen.
COPY --from=validacion /proyecto/VALIDACION.txt /usr/share/nginx/html/VALIDACION.txt

EXPOSE 80

# Nginx responde en /salud sin tocar la aplicacion, de modo que el orquestador
# puede comprobar el estado del contenedor sin descargar la pagina entera.
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost/salud || exit 1

CMD ["nginx", "-g", "daemon off;"]
