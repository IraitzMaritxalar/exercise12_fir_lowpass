# **FIR Low-Pass Filter Design and Analysis**

Este proyecto implementa y analiza un **filtro FIR pasa-bajos (Low-Pass)** en **MATLAB** utilizando el método directo basado en la **respuesta al impulso ideal truncada**.  
El archivo principal del proyecto es **`ex12_main.m`**.

---

## **📘 Descripción General**

El objetivo del script es:  
- Diseñar **filtros FIR pasa-bajos** con diferentes órdenes (**M = 20** y **M = 64**).  
- Analizar su **respuesta al impulso** y **respuesta en frecuencia**.  
- Comparar los efectos del **orden del filtro** sobre el comportamiento del sistema.

---

## **⚙️ Parámetros Principales**

| **Parámetro** | **Descripción** | **Valor** |
|----------------|------------------|------------|
| **`wc`** | Frecuencia de corte (en radianes) | **1** |
| **`M_values`** | Vector con los órdenes del filtro a analizar | **[20, 64]** |
| **`NFFT`** | Número de puntos FFT para la resolución en frecuencia | **1024** |

---

## **🧩 Estructura del Código**

**1️⃣ Inicialización**  
clc; clear; close all;

yaml
Copiar código
**→** Limpia la consola, las variables y cierra las figuras previas para iniciar una sesión limpia.

---

**2️⃣ Parámetros del filtro**  
wc = 1;
M_values = [20, 64];
NFFT = 1024;

yaml
Copiar código
**→** Define la **frecuencia de corte**, los **órdenes de los filtros** y el **número de puntos FFT**.

---

**3️⃣ Bucle principal**  
El código itera sobre los distintos valores de **M** para calcular y graficar los resultados de cada filtro.

**a) Cálculo de la respuesta al impulso**  
h_LP = sin(wc*(n - M/2)) ./ (pi*(n - M/2));
h_LP(n == M/2) = wc/pi;

markdown
Copiar código
- Implementa la **fórmula ideal** del filtro FIR pasa-bajos truncado.  
- Se corrige el valor en **n = M/2** para evitar **división por cero**.  
- Este proceso genera una **respuesta al impulso simétrica (fase lineal)**.

**b) Gráfica de la respuesta al impulso**  
stem(n, h_LP, 'filled');

yaml
Copiar código
- Muestra cómo varía el coeficiente del filtro en función de **n**.  
- A mayor **M**, el filtro se aproxima más al ideal.

---

**c) Cálculo de la respuesta en frecuencia**  
H_LP = fft(h_LP, NFFT);
w = linspace(-pi, pi, NFFT);

markdown
Copiar código
- Se calcula la **FFT** del filtro para obtener su **respuesta en frecuencia**.  
- Se usa **fftshift** posteriormente para **centrar el espectro**.

**d) Gráfica de la magnitud**  
plot(w/pi, abs(fftshift(H_LP)));

yaml
Copiar código
- Muestra la **magnitud** de la respuesta en frecuencia.  
- Permite observar la **banda de paso** y la **atenuación en la banda de rechazo**.

---

**4️⃣ Comparación entre órdenes**  
El script genera una gráfica conjunta comparando los filtros con **M = 20** y **M = 64**:

plot(w/pi, abs(fftshift(H_LP)), colors(idx), 'LineWidth', 1.5);
legend('M = 20', 'M = 64');

markdown
Copiar código

- A mayor orden (**M** más grande):  
  - **Transición más abrupta** entre banda de paso y banda de rechazo.  
  - **Mayor atenuación** fuera de la banda de paso.  
  - **Respuesta más cercana al filtro ideal.**

---

## **📊 Resultados Visuales**

El script genera automáticamente **tres tipos de figuras** por cada filtro:

1. **Respuesta al impulso** → `h_LP(n)`  
2. **Magnitud de la respuesta en frecuencia** → `|H_LP(e^{jω})|`  
3. **Comparación final** entre las magnitudes para **M = 20** y **M = 64**

---

## **💡 Conclusiones**

- Un **mayor orden (M)** implica un filtro más preciso, pero también **mayor complejidad computacional**.  
- El **ancho de banda de transición** disminuye con **M**.  
- Este método directo es ideal para **entender el comportamiento teórico** de los filtros FIR antes de aplicar **ventanas** u otras técnicas más avanzadas.
