# Informe Final del Proyecto Integrador

**Curso:** Herramientas de Desarrollo (100000S66T)
**Periodo:** 2026-II
**Proyecto:** Sistema de Matrícula
**Repositorio:** https://github.com/Rodrigo2326/sistema-matricula
**Aplicación desplegada:** https://rodrigo2326.github.io/sistema-matricula/
**Imagen del contenedor:** `ghcr.io/rodrigo2326/sistema-matricula:latest`
**Versión final:** v3.0.0
**Semana:** 18

---

## 1. La solución entregada

El Sistema de Matrícula es una aplicación web para el registro y consulta de
matrículas de estudiantes por ciclo académico. Se ejecuta en el navegador, sin
servidor ni instalación, y guarda la información en el almacenamiento local.

Sustituye la hoja de cálculo compartida con la que las áreas académicas
pequeñas registran las matrículas de cada ciclo: un archivo que se duplica
entre varias personas, sin validación de los datos, donde un mismo estudiante
termina registrado dos veces y consultar quién está matriculado en un curso
obliga a revisar fila por fila.

### 1.1. Funcionalidades

| Funcionalidad | Avance | Autor |
| --- | --- | --- |
| Registro de matrículas con validación | APF1 | Rodrigo Aparcana |
| Listado con contador y eliminación | APF1 | Rodrigo Aparcana |
| Búsqueda por nombre, código, carrera o curso | APF1 | Rodrigo Aparcana |
| Filtros por carrera y ciclo | APF1 | Arnold Díaz |
| Ordenamiento por columnas | APF1 | Arnold Díaz |
| Edición de matrículas registradas | APF1 | Giancarlo Ccahuana |
| Botón para limpiar el formulario | APF1 | Giancarlo Ccahuana |
| Ajustes de la barra de herramientas y del buscador | APF1 | Giancarlo Ccahuana |
| Exportación a CSV | APF1 | Rodrigo Aparcana |
| Resumen por carrera | APF1 | Rodrigo Aparcana |
| Catálogo de cursos con control de vacantes | APF2 | Rodrigo Aparcana |
| Constancia de matrícula imprimible | APF2 | Giancarlo Ccahuana |
| Panel de ocupación por curso | APF2 | Arnold Díaz |

El APF3 y la entrega final no agregaron funcionalidades: incorporaron la
automatización del proceso de desarrollo y el empaquetado en contenedor.

### 1.2. Las tres funcionalidades del segundo avance

**Catálogo de cursos con control de vacantes.** Hasta el APF1 el curso se
escribía a mano en un campo de texto libre, con dos consecuencias: el mismo
curso podía quedar registrado de varias formas, y no existía ninguna noción de
capacidad. Se podía matricular a cuarenta estudiantes en un aula de treinta.

El catálogo da de alta cada curso con su código, nombre, carrera, ciclo y
número de vacantes. El listado muestra la ocupación como `matriculados /
vacantes` y una etiqueta de estado. En el formulario de matrícula, el campo de
curso pasó a ser un selector alimentado por el catálogo, filtrado por la
carrera y el ciclo elegidos, que muestra las vacantes restantes y deshabilita
los cursos llenos. La validación rechaza la matrícula cuando el cupo se agotó,
de modo que la restricción no depende solo de la interfaz.

**Constancia de matrícula imprimible.** Una matrícula registrada solo existía
como una fila de una tabla; el estudiante no tenía comprobante. Se agregó una
vista con sus datos, el curso y su código, la carrera, el ciclo y las fechas de
matrícula y emisión, lista para imprimir o guardar como PDF.

La impresión se resolvió con una regla `@media print` en la hoja de estilos, y
no ocultando elementos con JavaScript. La diferencia importa: así la aplicación
no cambia de estado para imprimir, y lo que se imprime es siempre coherente con
lo que se ve.

**Panel de ocupación por curso.** El catálogo muestra la ocupación curso por
curso, pero leer veinte filas de números no da una lectura rápida de la
situación. El panel despliega una barra de progreso por curso con un semáforo
según el llenado —verde por debajo del 70 %, ámbar entre 70 % y 99 %, rojo al
100 %— y un aviso con cuántos cursos quedaron sin vacantes.

El panel reutiliza las funciones de conteo del módulo del catálogo en lugar de
recalcular la ocupación por su cuenta. No es un detalle de estilo: duplicar ese
cálculo habría permitido que los dos paneles mostraran números distintos.

### 1.3. Lo que la aplicación impide hacer

Tan relevante como lo que permite es lo que no deja:

- Matricular a un estudiante en un curso sin vacantes.
- Registrar dos veces al mismo estudiante en el mismo curso, distinguiendo
  cursos homónimos de carreras o ciclos distintos.
- Eliminar un curso que tenga estudiantes matriculados.
- Reducir las vacantes de un curso por debajo de su ocupación actual.
- Registrar un código de estudiante o un DNI con formato inválido.

### 1.4. Compatibilidad entre versiones

El catálogo de cursos introdujo un cambio incompatible: el curso de una
matrícula pasó de ser texto libre a una referencia al catálogo. Las matrículas
creadas antes de ese cambio no tienen código de curso.

En lugar de descartarlas o de forzar una migración, el código las reconoce
comparando nombre de curso, carrera y ciclo. Siguen contando en la ocupación y
siguen apareciendo en el listado y en la constancia. Es una decisión que se
paga en complejidad —hay dos caminos en varias funciones— pero evita que una
mejora del producto destruya los datos de quien ya lo usaba.

## 2. Evolución del proyecto

El proyecto atravesó cuatro etapas, y conviene describirlas porque el valor de
la entrega final está tanto en el recorrido como en el resultado.

### 2.1. APF1 — La base versionada

El primer avance estableció el repositorio, la rama principal y las ramas de
trabajo por funcionalidad. Se entregó la aplicación con ocho funcionalidades,
un historial con commits de los tres integrantes, fusiones explícitas y un
conflicto de integración resuelto y documentado.

La comprobación de que todo seguía funcionando era manual: alguien abría el
navegador y probaba.

### 2.2. APF2 — El flujo colaborativo

El segundo avance cambió cómo entraban los cambios. Se dejó de integrar
directamente sobre la rama principal: toda modificación pasó a entrar por Pull
Request, revisada por otro integrante y relacionada con una tarjeta del
tablero.

Ese avance produjo la primera evidencia de que la revisión servía para algo. La
revisión del catálogo de cursos encontró dos defectos reales: al renombrar un
curso, las matrículas seguían mostrando el nombre anterior; y el control de
duplicados comparaba el curso por nombre, de modo que dos cursos homónimos en
ciclos distintos bloqueaban matrículas legítimas.

### 2.3. APF3 — La automatización

El tercer avance sustituyó la comprobación manual por una automática. Se
incorporaron las pruebas, la verificación estática, los flujos de integración y
entrega continuas y el despliegue en la nube.

El resultado más útil no fue el pipeline sino lo que encontró al montarlo:
cuatro defectos que llevaban semanas en el código sin que nadie los notara, en
funcionalidades que el equipo había dado por terminadas.

### 2.4. Entrega final — El empaquetado

La entrega final no agregó funcionalidades. Empaquetó la aplicación en un
contenedor cuya construcción depende de que las validaciones pasen, automatizó
la publicación de la imagen y cerró la documentación.

## 3. Arquitectura de la solución

La aplicación es estática por decisión, no por limitación. El curso evalúa la
gestión técnica del desarrollo, y una solución sin servidor ni base de datos
deja todo el esfuerzo del lado que se evalúa.

### 3.1. Componentes

| Componente | Responsabilidad | Líneas |
| --- | --- | --- |
| `index.html` | Estructura de la interfaz y orden de carga | 236 |
| `css/estilos.css` | Presentación, incluida la vista de impresión | 541 |
| `js/app.js` | Registro, listado, búsqueda, filtros, orden, validación y CSV | 474 |
| `js/cursos.js` | Catálogo de cursos y control de vacantes | 356 |
| `js/constancia.js` | Constancia de matrícula imprimible | 60 |
| `js/ocupacion.js` | Panel de ocupación por curso | 80 |

Los módulos son scripts clásicos que comparten ámbito global y se cargan en
**orden de dependencia**: `app.js` define las utilidades comunes, `cursos.js`
añade el catálogo, y `constancia.js` y `ocupacion.js` se apoyan en ambos.

Ese orden no es una convención escrita en un documento que nadie lee: lo
comprueba una verificación automática, porque llegó a romperse al integrar el
APF2.

### 3.2. Modelo de datos

La aplicación maneja dos entidades, guardadas como listas en el almacenamiento
del navegador bajo las claves `matriculas` y `cursos`.

| Entidad | Campos |
| --- | --- |
| Matrícula | identificador, nombres, apellidos, código de estudiante, DNI, carrera, ciclo, código de curso, nombre del curso y fecha |
| Curso | código, nombre, carrera, ciclo y vacantes |

Una matrícula guarda **el código del curso y también su nombre**, lo que a
primera vista parece una duplicación innecesaria. Es deliberado: el nombre es
una copia que permite que el listado, la exportación a CSV y la constancia
sigan siendo legibles aunque el curso desaparezca del catálogo.

Esa copia tiene un coste que el proyecto descubrió por la vía de los hechos: al
renombrar un curso hay que propagar el nuevo nombre a las matrículas. La
revisión del APF2 detectó que no se hacía, y la del APF3 detectó que se hacía en
el momento equivocado —antes de confirmar que el catálogo se había guardado—,
lo que podía dejar matrículas apuntando a un curso inexistente.

### 3.3. Persistencia y sus límites

Los datos viven en el navegador de cada usuario. Eso trae ventajas reales
—ninguna instalación, ningún servidor, ningún coste— y una limitación que
conviene declarar sin rodeos: **las matrículas no se comparten entre equipos**.
Dos personas que usen la aplicación en máquinas distintas ven datos distintos.

Para el alcance del curso es aceptable, y la exportación a CSV ofrece una vía
de intercambio. Para un uso real sería lo primero a cambiar, y por eso encabeza
la lista de mejoras futuras.

El guardado puede fallar: modo privado, cuota agotada, permisos denegados. La
aplicación lo contempla desde el APF3: si la escritura falla, el estado en
memoria vuelve atrás y se avisa del error, en lugar de informar de un éxito que
no ocurrió.

### 3.4. Capas de automatización

| Capa | Herramienta | Qué hace |
| --- | --- | --- |
| Validación | Node `--test` con jsdom | 39 pruebas y 14 comprobaciones estáticas |
| Integración y entrega | GitHub Actions | Valida cada cambio y publica si pasa |
| Empaquetado | Docker con nginx | Imagen ejecutable en cualquier equipo |

## 4. Estrategia de pruebas

### 4.1. El problema a resolver

Los módulos de `js/` son scripts clásicos: no exportan nada y tocan el DOM en
cuanto se cargan, asumiendo que `index.html` ya existe. No se pueden importar
desde un archivo de pruebas sin reescribirlos.

Reescribirlos habría sido un cambio grande y arriesgado a tres semanas de la
entrega. En su lugar, el arnés **levanta el `index.html` real en un DOM
simulado y le inyecta los módulos como etiquetas `<script>`**. La ventaja
añadida es que así se prueba el mismo HTML que se publica.

Inyectarlos como etiquetas, y no evaluarlos, tiene una razón concreta: las
declaraciones `let` y `const` del ámbito global no cuelgan de `window`, y en un
*eval* indirecto van a un ámbito que se descarta al terminar. Las funciones
seguían accesibles pero el estado no.

### 4.2. Qué cubren las pruebas

| Archivo | Pruebas | Qué cubre |
| --- | --- | --- |
| `matriculas.test.js` | 15 | Registro, validaciones, duplicados, vacantes y persistencia |
| `cursos.test.js` | 12 | Catálogo, edición y panel de ocupación |
| `exportacion.test.js` | 7 | Exportación a CSV, filtros, orden y escapado |
| `ordenamiento.test.js` | 4 | Ordenamiento por fecha con datos incompletos |
| `integridad.test.js` | 3 | Coherencia entre el catálogo y las matrículas |

Cada incidencia resuelta dejó al menos una prueba que impide que vuelva. No es
una formalidad: tres de las siete incidencias del proyecto eran escenarios que
nadie habría probado a mano.

### 4.3. Verificación estática

Catorce comprobaciones sobre cosas **que ya rompieron este proyecto**:

- El balance de llaves de la hoja de estilos, y que ningún bloque quede anidado
  por error dentro de otra regla.
- El orden de carga de los módulos.
- Que cada archivo referenciado desde `index.html` exista.
- Que el `Dockerfile` copie todos los directorios que `index.html` referencia y
  valide el proyecto antes de construir la imagen.

La última nació de un riesgo concreto: si alguien agrega un directorio nuevo y
olvida copiarlo al contenedor, la aplicación funciona en local y se rompe al
desplegar.

### 4.4. La lección más cara

La primera versión de las pruebas de exportación **pasaba igual con el defecto
presente**. Comprobaban que el filtro devolvía la lista correcta, pero nunca
llegaban a ejecutar la función que fallaba.

Se detectó revirtiendo la corrección a propósito y comprobando que las pruebas
seguían en verde. El mismo error se repitió semanas después en una prueba del
almacenamiento, escrita por otro integrante.

De ahí salió la regla del equipo: **antes de dar una corrección por buena, hay
que revertirla y ver fallar la prueba**. Una prueba que pasa con y sin el
defecto es peor que no tener prueba, porque da una confianza que no
corresponde.

## 5. El flujo de trabajo del equipo

El diagrama del Anexo A resume el recorrido de un cambio desde que se escribe
hasta que llega al usuario. En palabras:

1. **Trabajo local.** El integrante toma una tarjeta del tablero, crea su rama,
   trabaja y ejecuta `npm run verificar` antes de subir nada.
2. **Propuesta.** Abre un Pull Request que referencia la tarjeta. El pipeline
   valida el cambio y construye la imagen del contenedor; otro integrante lee
   el código.
3. **Integración.** La rama entra en `main` conservando el punto de fusión y la
   tarjeta se cierra enlazada al Pull Request.
4. **Publicación.** La aplicación se republica en la nube y la imagen del
   contenedor se publica en el registro.

Dos reglas sostienen el flujo, y conviene enunciarlas porque son las que lo
hacen algo más que un trámite:

- **Una revisión del propio autor no cuenta como revisión.** Cuando un
  integrante se desvinculó al final del APF3 y quedaron tres Pull Requests sin
  revisar, no se cubrieron con una autorrevisión: se pidieron a otro
  integrante.
- **La imagen del contenedor no se construye si las validaciones fallan**,
  porque la etapa que sirve la aplicación depende de la que las ejecuta.

**Una excepción, declarada.** El flujo se respetó durante todo el proyecto con
una única salvedad: el informe de verificación del contenedor se subió
directamente a `main`, sin Pull Request ni revisión previa. Ocurrió el último
día y afecta a un archivo de documentación, no al código, pero se deja
constancia porque un informe que afirma que nada entra sin revisión no puede
callar el caso en que sí ocurrió.

La medida acordada a raíz de eso es activar la protección de la rama
principal, de modo que `main` solo admita cambios mediante Pull Request
aprobado. Mientras la regla dependa de que cada uno la recuerde, seguirá siendo
un acuerdo y no una garantía.

## 6. Empaquetado en contenedor

### 6.1. La imagen

El `Dockerfile` construye en dos etapas:

```dockerfile
FROM node:20-alpine AS validacion
...
RUN npm run verificar
RUN date -u '+Validado el %d/%m/%Y a las %H:%M UTC' > /proyecto/VALIDACION.txt

FROM nginx:1.27-alpine AS servidor
...
COPY --from=validacion /proyecto/VALIDACION.txt /usr/share/nginx/html/VALIDACION.txt
```

Esa última línea es la pieza clave y merece explicación. La segunda etapa
**copia un archivo que solo existe si las validaciones pasaron**. Si fallan, la
primera etapa se detiene, el archivo no se crea y la construcción de la imagen
se interrumpe. No hace falta un paso adicional que compruebe nada: la
dependencia entre etapas lo garantiza.

El comprobante viaja dentro de la imagen y se consulta en `/VALIDACION.txt`,
de modo que quien reciba la imagen puede verificar cuándo se validó.

La etapa final parte de `nginx:alpine` y copia únicamente lo que la aplicación
necesita. Ni las dependencias de prueba ni la documentación interna llegan al
contenedor: eso lo asegura el `.dockerignore`.

### 6.2. El servidor dentro del contenedor

`nginx.conf` resuelve tres cosas más allá de servir archivos:

- Un punto `/salud` que responde sin tocar la aplicación ni ensuciar el
  registro de acceso, para que el orquestador compruebe el estado del
  contenedor sin descargar la página entera.
- Caché diferenciada: el HTML no se cachea, para que un despliegue nuevo se vea
  de inmediato; los recursos estáticos sí, porque cambian con menos frecuencia.
- Compresión de los archivos de texto.

### 6.3. Verificación del contenedor

Construir no es lo mismo que funcionar. Una imagen puede construirse
correctamente y luego no servir nada, así que el flujo levanta el contenedor y
comprueba lo que responde:

| Comprobación | Resultado |
| --- | --- |
| Página principal | HTTP 200 |
| Hoja de estilos | HTTP 200 |
| Los cuatro módulos JavaScript | HTTP 200 |
| Punto de comprobación `/salud` | HTTP 200 |
| La página contiene el título de la aplicación | correcto |
| Estado de salud declarado por el contenedor | correcto |

Solo si todo eso pasa, la imagen se publica.

### 6.4. Publicación y ejecución

La imagen se publica en el registro de contenedores de GitHub con tres
etiquetas: `latest`, el nombre de la rama y el identificador corto del commit.
Esa última permite ejecutar exactamente la versión que se quiera, no solo la
más reciente.

```bash
docker run -p 8080:80 ghcr.io/rodrigo2326/sistema-matricula:latest
```

O construyéndola desde el repositorio:

```bash
docker compose up --build
```

Una rama en revisión se construye y se verifica, pero **no se publica**: no
debe dejar imágenes sueltas en el registro.

## 7. Herramientas utilizadas

| Necesidad | Herramienta | Para qué se usó |
| --- | --- | --- |
| Control de versiones | Git | Historial, ramas y fusiones |
| Repositorio remoto | GitHub | Colaboración y revisión de código |
| Gestión de actividades | GitHub Issues | 21 tarjetas con responsable, etiqueta e hito |
| Gestión del proyecto | Hitos de GitHub | Un hito por avance, con fecha límite |
| Colaboración del equipo | Microsoft Teams | Reunión diaria de 10:00 a 10:30 |
| Pruebas | Node `--test` con jsdom | 39 pruebas sobre la lógica de la aplicación |
| Integración continua | GitHub Actions | Validación de cada cambio |
| Entrega continua | GitHub Actions | Publicación automática |
| Plataforma en la nube | GitHub Pages | Entorno accesible públicamente |
| Contenedores | Docker con nginx | Empaquetado y ejecución reproducible |
| Registro de imágenes | GitHub Container Registry | Distribución de la imagen |

### 7.1. Por qué estas y no otras

El criterio fue **no incorporar herramientas que el equipo no pueda explicar**.
El lineamiento advierte contra presentar pipelines o despliegues copiados, y
una cadena con empaquetador, framework de pruebas y servicio de despliegue
externo habría sido más vistosa pero más difícil de sostener en la
sustentación.

Por eso las pruebas usan el runner que ya trae Node en lugar de un framework
externo, y la única dependencia de desarrollo del proyecto es jsdom.

Quedó deliberadamente fuera un analizador de estilo de código. Habría sido
fácil de añadir, pero sus avisos no son defectos, y el objetivo era que una
ejecución en rojo significara siempre que algo está roto.

## 8. Trazabilidad del proyecto

### 8.1. Cifras del semestre

| Indicador | Valor |
| --- | --- |
| Commits | 121 |
| Ramas creadas | 52: 51 en GitHub, incluida `main`, y una borrada |
| Pull Requests | 31: 30 integrados (del #2 al #52) y uno cerrado sin integrar (#1) |
| Tarjetas del tablero | 21 |
| Incidencias registradas y resueltas | 7 de 7 |
| Pruebas automatizadas | 39 |
| Comprobaciones estáticas | 14 |
| Ejecuciones del pipeline | 76, con 69 correctas |
| Releases publicadas | 3 (`v2.0.0`, `v3.0.0-rc.1` y `v3.0.0`) |

Las cifras se tomaron de GitHub y de `git` al cierre, antes del Pull Request
de revisión de este informe. De las 52 ramas, 51 siguen en GitHub; la restante,
`feature-editar-matricula`, se borró al cerrarse sin integrar el Pull Request
#1, y el trabajo se rehízo en `feature/editar-matricula`. Las siete ejecuciones
fallidas son seis del flujo de entrega continua y una del flujo del contenedor.

### 8.2. La cadena completa de un cambio

Cualquier modificación del producto se puede recorrer en los dos sentidos.
Tomando la incidencia **#20** como ejemplo:

| Paso | Evidencia |
| --- | --- |
| Incidencia registrada | Comportamiento, reproducción, causa y criterios |
| Rama de trabajo | `fix/csv-ignora-filtros` |
| Commits | El cambio y su prueba de regresión |
| Pull Request | #28, con `Closes #20` |
| Validación | Pipeline en verde |
| Revisión | Un integrante distinto del autor |
| Cierre | Automático al integrar |
| Publicación | Republicación en la nube y nueva imagen |

### 8.3. Evolución de las versiones

| Versión | Avance | Qué incorporó |
| --- | --- | --- |
| `v2.0.0` | APF2 | Catálogo de cursos, constancia y panel de ocupación |
| `v3.0.0-rc.1` | APF3 | Automatización, pruebas y despliegue en la nube |
| `v3.0.0` | Final | Empaquetado en contenedor y documentación final |

## 9. Catálogo de incidencias

Las siete incidencias del proyecto se registraron con el comportamiento
observado, los pasos para reproducirlas, la causa identificada en el código y
sus criterios de aceptación. Todas quedaron resueltas.

| # | Incidencia | Origen | Autor de la corrección |
| --- | --- | --- | --- |
| 20 | Exportar CSV ignoraba los filtros activos del listado | Arnés de pruebas | Rodrigo Aparcana |
| 21 | Ordenar por fecha fallaba si una matrícula no tenía fecha | Arnés de pruebas | Giancarlo Ccahuana |
| 22 | El panel de ocupación mostraba `NaN%` con cero vacantes | Arnés de pruebas | Arnold Díaz |
| 23 | El aviso de éxito aparecía antes de guardar | Arnés de pruebas | Arnold Díaz |
| 29 | El sitio desplegado registraba un 404 de `favicon.ico` | Verificación del entorno | Rodrigo Aparcana |
| 34 | Dos despliegues simultáneos competían y uno fallaba | Revisión del pipeline | Rodrigo Aparcana |
| 48 | El despliegue no encontraba su artefacto | Revisión del pipeline | Rodrigo Aparcana |

Conviene señalar de dónde salieron. **Ninguna se inventó para cumplir con el
requisito**: cuatro las encontró el arnés de pruebas al someter la aplicación a
casos que nadie prueba a mano —un curso con cero vacantes, una matrícula sin
fecha, un almacenamiento que rechaza la escritura—, una la verificación del
entorno desplegado y dos la revisión del propio historial de ejecuciones.

### 9.1. Dos defectos introducidos al corregir otros

Dos de las observaciones de la revisión del APF3 merecen mención aparte, porque
señalan un riesgo que las pruebas automáticas no cubren.

La corrección de la incidencia **#22** resolvió el `NaN` devolviendo cero por
ciento cuando un curso no declara vacantes. Pero un curso con cero vacantes y
tres matriculados está **sobrepasado**, no vacío: la corrección dejó el caso
más grave pintado de verde, es decir mostrado como el más tranquilo.

La corrección de la incidencia **#23** añadió un retroceso del estado ante un
fallo de guardado. El retroceso estaba incompleto: las matrículas se propagaban
y guardaban antes que el catálogo, de modo que al fallar ese guardado quedaban
apuntando a un código de curso que nunca llegó a existir. Reproducido: tras el
fallo, la matrícula apuntaba a un código inexistente y el curso original
declaraba cero ocupación teniendo un estudiante.

Ninguno de los dos era detectable por las pruebas ni por la verificación
estática, porque ambas comprueban que el código hace lo que dice, no que lo que
dice sea lo correcto. Los detectó Giancarlo Ccahuana en la revisión de código.

## 10. Participación del equipo

| Integrante | Rol | Commits | Aporte principal |
| --- | --- | --- | --- |
| Aparcana Mamani Rodrigo Alonso | Repositorio y documentación | 102 | Base de la aplicación, catálogo de cursos, automatización, contenedor y documentación |
| Ccahuana Huillca Giancarlo | Funcional | 10 | Edición de matrículas, constancia imprimible, corrección del ordenamiento y revisión de código |
| Arnold Jhuncor Díaz Silva | Calidad y automatización | 9 | Filtros, ordenamiento, panel de ocupación y dos correcciones de robustez |

El reparto de commits es desigual y conviene decirlo con precisión en lugar de
disimularlo. También conviene matizarlo, porque el número bruto no mide lo
mismo que el aporte:

De los 102 commits del responsable de repositorio, una parte corresponde a
fusiones de Pull Requests y a documentación. Y las diez contribuciones de
Giancarlo Ccahuana incluyen **la revisión de código, en la que hizo cinco observaciones, dos de
ellas defectos introducidos al corregir otros**, que ninguna prueba automática
podía detectar.

Hacia el final del APF3, Arnold Díaz comunicó que no podría completar sus
tareas pendientes. Su aporte ya integrado se mantiene, y las tareas restantes
se reasignaron de forma explícita, dejando constancia en las propias tarjetas
para que el historial del repositorio y los informes digan lo mismo.

## 11. Dificultades principales

**El orden de integración importa más de lo que parece.** En el APF2, retrasar
la integración del catálogo de cursos dejó a los otros dos integrantes sin una
base actualizada: uno ramificó desde la rama del catálogo y el otro arrancó
desde `main`, sin él, lo que lo llevó a reescribir dos funciones que ya
existían. Esas funciones duplicadas habrían roto el conteo de ocupación.

**Resolver un conflicto no termina al quitar los marcadores.** Al integrar el
APF2, la resolución de un conflicto en la hoja de estilos perdió una llave de
cierre y dejó medio archivo anidado dentro de una regla `@media print`. La
aplicación no daba ningún error; simplemente las barras del panel perdían el
color en pantalla. Se detectó al volver a abrir la aplicación, no al leer el
código.

**Una prueba mal escrita es peor que ninguna.** Ocurrió dos veces en el APF3,
con dos autores distintos. Las pruebas comprobaban un escenario que nunca
llegaba a producirse, y pasaban igual con el defecto presente.

**Lo elegante no siempre es lo fiable.** El flujo de entrega continua se
encadenaba al de integración mediante `workflow_run`, evitando repetir las
validaciones. Fallaba en cuatro de cada siete ejecuciones porque la búsqueda
del artefacto no resultaba fiable en ese contexto. Repetir las validaciones
cuesta quince segundos y el problema desapareció.

**La validación dentro de la imagen necesita más de lo que parece.** La
primera construcción del contenedor falló porque una de las comprobaciones
estáticas lee el propio `Dockerfile`, y el `Dockerfile` no estaba entre los
archivos copiados a la etapa de validación.

## 12. Lecciones aprendidas

**Comprobar que la prueba falla antes de darla por buena.** Es la regla que
salió de los dos episodios de pruebas vacías. Revertir la corrección y ver
fallar la prueba cuesta un minuto y es lo único que demuestra que cubre algo.

**La revisión humana y la automática no se sustituyen.** Las 39 pruebas y las
14 comprobaciones estáticas verifican que el código hace lo que dice. Que lo
que dice sea lo correcto solo lo vio una persona leyendo: de las cinco
observaciones de revisión del APF3, dos eran defectos introducidos al corregir
otros.

**Un Pull Request aprobado hay que integrarlo de inmediato.** Mientras siga
abierto bloquea a quien dependa de él.

**Una regla que no se puede hacer cumplir, no es una regla.** El equipo acordó
desde el APF2 que nada entraría en la rama principal sin Pull Request, y se
cumplió durante tres meses. Bastó un día de prisa para saltársela. La lección
no es que alguien se equivocara, sino que el flujo descansaba enteramente en la
disciplina de los tres y no en una restricción del repositorio.

**Conservar los fallos del historial.** Las siete ejecuciones en rojo del
pipeline corresponden a problemas reales ya resueltos y están explicadas en los
informes. Un historial impecable en setenta y seis ejecuciones sería menos creíble que
uno que muestra los tropiezos y cómo se superaron.

**Automatizar cambia de qué se habla.** Antes del APF3, buena parte de la
reunión diaria se iba en confirmar que lo subido por uno no rompía lo de los
demás. Con el pipeline validando cada Pull Request, esa pregunta se responde
sola y la reunión pasó a discutir decisiones.

## 13. Mejoras futuras

- **Base de datos en servidor**, en lugar del almacenamiento del navegador, lo
  que permitiría compartir las matrículas entre equipos. Es la limitación más
  seria de la solución actual.
- **Autenticación**, para distinguir quién registra cada matrícula.
- **Importación desde CSV**, complementando la exportación.
- **Resolver la deuda técnica del nombre del artefacto** en el flujo de entrega
  continua, señalada en la revisión del Pull Request #35.
- **Desplegar el contenedor en una plataforma de ejecución gestionada**, para
  que la versión en contenedor tenga también una URL pública permanente.
- **Activar la protección de la rama principal**, exigiendo Pull Request
  aprobado para integrar. Es la medida que convierte en garantía el acuerdo que
  hasta ahora dependía de la disciplina del equipo.

## 14. Guía de demostración

La sustentación incluye una demostración técnica. Este es el recorrido previsto,
con lo que debería verse en cada paso.

| Parte | Responsable |
| --- | --- |
| 14.1. La aplicación | Arnold Díaz. Si no asiste, la asume Giancarlo Ccahuana |
| 14.2. El seguimiento de una incidencia y la revisión de código (9.1) | Giancarlo Ccahuana |
| 14.3. El pipeline | Rodrigo Aparcana |
| 14.4. El contenedor | Rodrigo Aparcana |

### 14.1. La aplicación

1. Abrir https://rodrigo2326.github.io/sistema-matricula/ con la consola del
   navegador visible: no debe aparecer ningún error.
2. Dejar un curso con dos vacantes y matricular a dos estudiantes. El catálogo
   pasa a `2 / 2` y el estado a *Sin vacantes*.
3. Intentar una tercera matrícula en ese curso: la opción aparece
   deshabilitada y la validación la rechaza.
4. Abrir el panel de ocupación y mostrar los tres niveles del semáforo.
5. Emitir una constancia e imprimirla: solo sale la hoja.

### 14.2. El seguimiento de una incidencia

Recorrer la cadena completa de la incidencia #21, en este orden:

incidencia → rama `fix/orden-fecha-sin-dato` → commits, con la prueba de
regresión en `tests/ordenamiento.test.js` → Pull Request #37 → pipeline en
verde → revisión de otro integrante → cierre automático al integrar →
republicación en la nube.

A continuación, mostrar la revisión de código de la sección 9.1: los dos
defectos introducidos al corregir otros, con la observación en la línea concreta
del Pull Request y la corrección que generó.

### 14.3. El pipeline

1. Mostrar el historial de ejecuciones, incluidas las fallidas, y explicar a
   qué problema corresponde cada una.
2. Abrir una ejecución del flujo del contenedor y mostrar la salida que
   comprueba los siete recursos servidos.

### 14.4. El contenedor

La PC de la demostración necesita Docker Desktop instalado y en ejecución.

```bash
docker run -p 8080:80 ghcr.io/rodrigo2326/sistema-matricula:latest
```

Abrir `http://localhost:8080` y mostrar también `/VALIDACION.txt`, que acredita
cuándo se validó la imagen.

### 14.5. Preguntas previsibles

- **¿Por qué el despliegue valida de nuevo si el pipeline ya validó?** Porque
  encadenarlo al otro flujo resultó poco fiable. Se explica en la sección 11.
- **¿Por qué la imagen se construye en dos etapas?** Para que la segunda
  dependa de la primera y una imagen defectuosa no llegue a construirse.
- **¿Cómo se garantiza que nadie apruebe su propio cambio?** Es una regla del
  equipo, visible en el historial: los Pull Requests llevan la revisión de un
  integrante distinto del autor.

## 15. Conclusiones

El proyecto cumplió su objetivo. La solución es funcional, está desplegada y
empaquetada, y su evolución se puede rastrear desde el primer commit: no hay
carpetas paralelas, ni copias, ni versiones que aparezcan de la nada.

Lo que más cambió a lo largo del semestre no fue el producto sino la forma de
construirlo. La aplicación creció de forma modesta —tres funcionalidades nuevas
en todo el periodo— mientras que el proceso pasó de subir cambios directamente
a `main` a un flujo en el que cada modificación se valida sola, se revisa, se
relaciona con una tarea y se publica sin intervención manual.

El resultado más útil del semestre no es el pipeline ni el contenedor, sino lo
que encontraron al montarlos: siete defectos reales que llevaban semanas en el
código, incluidos varios en funcionalidades que el equipo había dado por
terminadas y revisadas.

---

# Anexos

Las figuras de esta sección no cuentan para la extensión del informe.

## Anexo A. Flujo de trabajo de desarrollo

![Figura 1. Recorrido de un cambio desde que se escribe hasta que llega al usuario. Cada paso automático puede detener la cadena.](evidencias-final/diagrama-flujo-trabajo.png)

## Anexo B. La aplicación en funcionamiento

![Figura 2. Catálogo de cursos. Cada curso declara sus vacantes y el listado muestra la ocupación actual y el estado del cupo.](evidencias-apf3/capturas/10-app-catalogo.png)

![Figura 3. Formulario de matrícula. El curso se elige del catálogo, filtrado por carrera y ciclo, mostrando las vacantes restantes.](evidencias-apf3/capturas/11-app-selector-cursos.png)

![Figura 4. Panel de ocupación por curso, con los tres niveles del semáforo.](evidencias-apf3/capturas/12-app-panel-ocupacion.png)

![Figura 5. Constancia de matrícula.](evidencias-apf3/capturas/13-app-constancia.png)

## Anexo C. Automatización y contenedor

![Figura 6. Historial de ejecuciones del pipeline, con los tres flujos del proyecto.](evidencias-final/01-pipeline-completo.png)

![Figura 7. Flujo del contenedor: construye la imagen, la levanta, comprueba que sirve la aplicación y solo entonces la publica.](evidencias-final/02-flujo-contenedor.png)

![Figura 8. Imagen publicada en el registro de contenedores, con sus etiquetas.](evidencias-final/03-imagen-publicada.png)

## Anexo D. Trazabilidad

![Figura 9. Pull Requests del proyecto.](evidencias-final/04-pull-requests.png)

![Figura 10. Incidencias registradas, todas resueltas y con su responsable.](evidencias-apf3/capturas/04-incidencias.png)

![Figura 11. Releases publicadas a lo largo del semestre.](evidencias-final/05-releases.png)

## Anexo E. Colaboración del equipo

![Figura 12. Calendario de Microsoft Teams con la reunión de coordinación diaria de lunes a viernes, de 10:00 a 10:30.](evidencias-apf3/capturas/15-teams-calendario-recurrente.png)

![Figura 13. Detalle de la reunión, que confirma su condición de serie recurrente y los tres integrantes convocados.](evidencias-apf3/capturas/16-teams-detalle-recurrencia.png)
