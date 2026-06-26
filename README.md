# Pascal: Motor de Videojuego de Tablero Gráfico con Animación por Coordenadas Dinámicas

Este repositorio contiene un desarrollo de software de escritorio interactivo desarrollado en **Pascal** utilizando el entorno **Lazarus / Delphi**. La aplicación implementa el motor de un juego de tablero lineal donde un avatar gráfico (`TImage`) se desplaza asíncronamente sobre un lienzo en función de los valores pseudoaleatorios arrojados por un dado. El núcleo del proyecto destaca por manipular directamente vectores de coordenadas de la interfaz de usuario en tiempo de ejecución y procesar una máquina de estados para evaluar casilleros con efectos físicos especiales (desplazamientos acelerados y retrocesos).

---

## 📊 Interfaz Gráfica del Videojuego

Para documentar tu diseño visual del tablero en forma de "U" y sus casilleros especiales, guarda la captura de pantalla de tu formulario en la raíz del repositorio con el nombre exacto de `interfaz_tablero.png`:

![Interfaz del Juego de Tablero](interfaz_tablero.png)

---

## ⚙️ Arquitectura del Motor Gráfico y Eventos

El archivo fuente `src/Unit1.pas` administra la lógica espacial y los hilos de control mediante procedimientos estructurados:

### 1. Sistema de Mapeo por Coordenadas Cartesianas (`case..of`)
Para simular el avance físico de la ficha por el mapa, el sistema asocia el índice numérico del casillero absoluto (`posicion_actual`) con los píxeles de desplazamiento vertical (`Top`) y horizontal (`Left`) dentro del contenedor padre, reubicando el componente de forma instantánea:
```pascal
case posicion_actual of
  1: begin img_jugador.Top := 128; img_jugador.Left := 56; end;
  2: begin img_jugador.Top := 190; img_jugador.Left := 56; end;
  // ... Mapeo secuencial del subrango coordenado (1 al 14)
  14: begin img_jugador.Top := 64; img_jugador.Left := 184; showmessage('¡Ganaste!'); end;
end;

```

### 2. Motor de Eventos Especiales por Colisión Matricial

Al finalizar la fase de desplazamiento lineal, el puntero ingresa a una segunda estructura de evaluación selectiva multinivel. Si la variable de posición coincide con un hito geográfico con propiedades especiales, se ejecutan reubicaciones forzadas:

* **Agujero Negro (Casillero 3):** Aplica penalización por evento crítico, forzando el retorno al Casillero 1.
* **Saturno (Casillero 5) & Estrella (Casillero 8):** Actúan como vectores de aceleración lógica, adelantando la ficha +1 y +3 casilleros respectivamente.
* **Nube de Tormenta (Casillero 9):** Ejecuta un retroceso físico de -3 posiciones.
* **Arcoíris (Casillero 12):** Funciona como un atajo de victoria instantánea, transportando el avatar directamente al nodo meta final (Casillero 14).

---

## 🛠️ Conceptos Técnicos Aplicados

* **Animación por Manipulación de Atributos Espaciales (`Top` / `Left`)**: Alteración en tiempo de ejecución de las propiedades de localización de objetos de la clase `TImage` para simular transiciones y renderizado de movimiento en dos dimensiones.
* **Estructuras de Control Secuencial Indexadas**: Uso combinado de bucles `for..to..do` para el cómputo secuencial intermedio de posiciones y sentencias `case..of` para optimizar la lectura de caminos múltiples frente a condicionales `if` anidados repetitivos.
* **Controladores de Estado de Interfaz (`Enabled`)**: Alternancia asíncrona de las propiedades de activación de los controles de comando (`bin_dado.enabled`) para bloquear interacciones redundantes y forzar la ejecución secuencial del hilo de juego (Tirar -> Mover -> Tirar).
