# Práctica de Robótica Móvil: Robot Diferencial

**Alumno:** Francisco Javier Gonzalez Hernandez  
**Número de Control:** 22020626  
**Materia:** Robótica Móvil  

---

## Descripción del Proyecto
En este repositorio se encuentra el desarrollo y análisis de la cinemática y control de un robot móvil de tracción diferencial. El proyecto está dividido en tres fases principales que demuestran el comportamiento del robot bajo diferentes condiciones de movimiento, trayectorias libres y limitaciones físicas de los actuadores.

## Estructura del Repositorio
Los archivos están organizados en las siguientes carpetas:

* **`CINEMATICA_DIRECTA/`**: Contiene los programas que calculan la posición del robot a partir de las velocidades de sus ruedas. Incluye el diseño libre de una trayectoria.
* **`CINEMATICA_INVERSA/`**: Contiene los programas para calcular las velocidades requeridas en las ruedas para seguir un perfil de velocidad lineal y angular.
* **`CONTROL/`**: Contiene el control cinemático de posición y el análisis del efecto de la saturación de los motores.

## Instrucciones de Ejecución
No es necesario instalar librerías externas o complementos. Para ejecutar las simulaciones, simplemente sigue estos pasos:

1. Copia o descarga este repositorio en tu computadora.
2. Abre la aplicacion MATLAB
3. Navega hacia la carpeta correspondiente de las pruebas que deseas realizar.
4. Abre el archivo `.m` deseado y presiona el botón *Ejecutar*.

## Resultados y Gráficas
Dentro de cada carpeta, además del código fuente, se incluyen ejemplos de los resultados generados por los scripts para una visualización rápida sin necesidad de ejecutar el código. Encontrarás:
* Imágenes `.png` y `.jpg` con las gráficas de trayectoria 3D y el comportamiento de los estados a través del tiempo.
* Animaciones `.gif` que muestran el movimiento del chasis y las llantas del robot simulando la trayectoria de manera fluida.

## Parámetros Físicos Utilizados
Para estandarizar los cálculos en todas las simulaciones, el robot fue modelado con las siguientes dimensiones físicas:
* **Distancia entre ruedas (L):** $0.20$ m
* **Radio de las ruedas (r):** $0.05$ m
