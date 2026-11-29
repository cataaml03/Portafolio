# Monitor de Coyuntura y Proyección de la Inflación en Chile

**Ciencia de Datos para Economía – Trabajo Semestral**

**Integrantes:** Marco Garrido - Catalina Martínez - Gonzalo Mendoza

**Hito 3 | Fecha de corte de las series: 31 de octubre de 2026**

## 1. Descripción del proyecto

Este proyecto tiene como finalidad analizar la evolución de la inflación en Chile y realizar una proyección para los próximos doce meses, considerando las diferencias entre sus componentes transables y no transables, además de diversos factores económicos internos y externos.

Para ello, desarrollamos un proceso de extracción de datos desde APIs oficiales, almacenamiento en SQLite, transformación mediante consultas SQL, análisis estadístico, estimación de modelos de pronóstico y visualización de resultados mediante Python.

### Pregunta de investigación

**¿Cuál será la trayectoria de la inflación en Chile durante los próximos 12 meses y qué factores internos y externos tendrán mayor relación con su evolución, considerando las diferencias entre sus componentes transables y no transables?**

## 2. Objetivos del proyecto

- Analizar la evolución histórica y reciente de la inflación en Chile.
- Identificar diferencias entre la inflación transable y no transable.
- Estudiar la asociación de la inflación con factores económicos internos y externos.
- Desarrollar modelos de pronóstico para los próximos doce meses.
- Evaluar la capacidad predictiva de los modelos fuera de muestra.
- Construir un dashboard reproducible en Python.

## 3. Fuentes y datos utilizados

Los datos fueron obtenidos desde las siguientes fuentes oficiales:

- [Banco Central de Chile](https://www.bcentral.cl/)
- [API de la Base de Datos Estadísticos del BCCh](https://si3.bcentral.cl/Siete/es/Siete/API)
- [Federal Reserve Economic Data (FRED)](https://fred.stlouisfed.org/)

Se utilizaron las siguientes doce series económicas:

| Variable | Fuente | Frecuencia original |
|---|---|---|
| Inflación IPC total interanual | BCCh | Mensual |
| IPC, variación mensual | BCCh | Mensual |
| IPC transables | BCCh | Mensual |
| IPC no transables | BCCh | Mensual |
| IPC sin alimentos y energía (SAE) | BCCh | Mensual |
| Tipo de cambio observado (CLP/USD) | BCCh | Diaria |
| Tasa de Política Monetaria (TPM) | BCCh | Diaria |
| Imacec | BCCh | Mensual |
| Tasa de desempleo nacional | BCCh | Mensual |
| Precio internacional del petróleo Brent | BCCh | Mensual |
| IPC de Estados Unidos | FRED | Mensual |
| Tasa Fed Funds | FRED | Mensual |

La base de datos utilizada en el Hito 3 comprende el período entre enero de 2010 y octubre de 2026, sujeto a la disponibilidad de cada serie.

La serie objetivo de inflación interanual comprende desde enero de 2011 hasta octubre de 2026.

## 4. Pipeline de datos

El proyecto sigue el siguiente flujo de trabajo:

```mermaid
flowchart TD
    A[APIs BCCh y FRED] --> B[Extracción de datos con Python]
    B --> C[Almacenamiento en SQLite]
    C --> D[Validación y consultas SQL]
    D --> E[Transformación de series mensuales]
    E --> F[Diagnóstico de coyuntura]
    E --> G[Modelos de pronóstico]
    G --> H[Evaluación fuera de muestra]
    H --> I[Selección del modelo]
    F --> J[Dashboard en Python]
    I --> J
    J --> K[Informe y presentación]
```

Las variables de frecuencia diaria fueron agregadas a frecuencia mensual. Asimismo, se calcularon variaciones interanuales y se incorporaron rezagos para el análisis estadístico y predictivo.

## 5. Estructura del repositorio

```text
Portafolio/
├── dashboard/
│   └── dashboard_inflacion.png
├── data/
│   └── .gitkeep
├── docs/
│   ├── figuras/
│   └── resultados/
├── notebooks/
│   ├── 01_pipeline_datos.ipynb
│   ├── 02_analisis_ejemplo.ipynb
│   ├── 03_analisis_coyuntura_inflacion.ipynb
│   ├── 04_diagnostico_coyuntura.ipynb
│   └── 05_modelos_pronostico.ipynb
├── sql/
│   ├── 01_esquema.sql
│   ├── 02_consultas_ejemplo.sql
│   ├── 03_consultas_ejemplo.sql
│   ├── 04_consultas_inflacion.sql
│   ├── 05_validacion_datos.sql
│   └── 06_panel_mensual_hito3.sql
├── src/
│   ├── config.py
│   ├── extraccion.py
│   ├── carga_db.py
│   └── exportar_powerbi.py
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

### Archivos principales del Hito 3

- `notebooks/04_diagnostico_coyuntura.ipynb`: análisis descriptivo, validación, transformaciones, gráficos, correlaciones y rezagos.
- `notebooks/05_modelos_pronostico.ipynb`: metodología, estimación, evaluación de modelos, pronósticos y generación del dashboard.
- `sql/06_panel_mensual_hito3.sql`: consulta SQL utilizada para construir la base mensual de análisis.
- `docs/figuras/`: gráficos generados durante el desarrollo del proyecto.
- `docs/resultados/`: bases mensuales, métricas de evaluación y pronósticos exportados en formato CSV.
- `dashboard/dashboard_inflacion.png`: dashboard final generado mediante Python.

Los archivos correspondientes a los hitos anteriores se mantienen como parte del historial y desarrollo del proyecto.

## 6. Instrucciones de reproducción

### Paso 1. Clonar el repositorio

```bash
git clone https://github.com/cataaml03/Portafolio.git
cd Portafolio
git switch hito-3
```

Las instrucciones corresponden a la rama de trabajo del Hito 3, una vez publicada en GitHub.

### Paso 2. Instalar las dependencias

Se requiere Python y un entorno compatible con Jupyter Notebook. El desarrollo del proyecto se realizó utilizando Python 3.14.6 mediante Anaconda y Visual Studio Code.

Desde el entorno de Python seleccionado, ejecutar:

```bash
python -m pip install -r requirements.txt
```

Las principales librerías utilizadas son pandas, NumPy, Matplotlib, statsmodels, scikit-learn, requests, SQLAlchemy y python-dotenv.

### Paso 3. Configurar las credenciales

Crear un archivo `.env` a partir de la plantilla `.env.example`.

En Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

Completar el archivo con las credenciales personales:

```ini
BCCH_USUARIO=correo_registrado
BCCH_PASSWORD=contraseña
FRED_API_KEY=clave_api
```

El archivo `.env` contiene información privada y nunca debe subirse a GitHub.

### Paso 4. Descargar los datos y generar SQLite

Desde la carpeta principal del proyecto, ejecutar:

```bash
python src/carga_db.py --desde 2010-01-01 --hasta 2026-10-31
```

En caso de utilizar Anaconda en Windows y que Python no se encuentre disponible directamente en la terminal, se puede utilizar:

```powershell
& "$HOME\anaconda3\python.exe" src/carga_db.py --desde 2010-01-01 --hasta 2026-10-31
```

El programa descarga las doce series económicas y genera la base local `data/coyuntura.db`.

Se debe verificar que las series finalicen correctamente con el mensaje `[OK]`.

La base de datos local no se incluye en GitHub, ya que puede generarse mediante el pipeline de extracción.

### Paso 5. Ejecutar los notebooks

Abrir el proyecto en Visual Studio Code y seleccionar el entorno de Python que contiene las dependencias instaladas.

Ejecutar los siguientes notebooks en orden, utilizando la opción Run All:

1. `notebooks/04_diagnostico_coyuntura.ipynb`
2. `notebooks/05_modelos_pronostico.ipynb`

El primer notebook genera el diagnóstico y la consulta SQL utilizada posteriormente.

El segundo notebook ejecuta los modelos, genera los pronósticos, exporta los resultados y construye el dashboard.

### Paso 6. Consultar los resultados

Los archivos se generan automáticamente en:

- `docs/figuras/`
- `docs/resultados/`
- `dashboard/`

No es necesario editar manualmente los datos ni los resultados.

## 7. Consultas SQL y calidad de los datos

Las consultas desarrolladas incorporan operaciones como JOIN, GROUP BY, AVG y funciones de ventana LAG() para relacionar tablas, agregar información y calcular variaciones interanuales.

También se incorporaron consultas de validación para verificar la integridad y consistencia de la base SQLite.

Los resultados de la validación del Hito 3 fueron:

| Indicador | Resultado |
|---|---:|
| Series económicas | 12 |
| Observaciones almacenadas | 10.391 |
| Valores nulos almacenados | 0 |
| Registros duplicados | 0 |
| Integridad SQLite | Correcta |
| Inconsistencias de llaves foráneas | 0 |
| Filas de la base mensual | 202 |
| Observaciones de inflación interanual | 190 |

Se identificaron algunas observaciones no disponibles en las series de origen, como el IPC estadounidense de octubre de 2025 y el Imacec de octubre de 2026.

Estas ausencias se conservaron en el análisis descriptivo. Para la regresión predictiva se aplicó una imputación limitada de la inflación estadounidense mediante el último valor disponible, sin utilizar información futura.

## 8. Diagnóstico de coyuntura

Los principales resultados del análisis corresponden a octubre de 2026, salvo cuando se indica otra fecha.

| Indicador | Último valor |
|---|---:|
| Inflación total interanual | 4,50% |
| Inflación transable | 4,68% |
| Inflación no transable | 4,32% |
| Inflación subyacente SAE | 3,27% |
| Brecha respecto a la meta del BCCh | +1,50 pp. |
| Tasa de desempleo | 9,98% |
| Tasa de Política Monetaria | 4,50% |
| Imacec interanual (septiembre) | -0,06% |
| Variación interanual del tipo de cambio | 2,97% |
| Variación interanual del petróleo Brent | 92,02% |

Los resultados muestran una aceleración reciente de la inflación, acompañada de un mayor dinamismo de los precios transables y un debilitamiento de la actividad económica interna.

El análisis de correlaciones respalda parcialmente la hipótesis de que los factores externos presentan una mayor asociación con la inflación transable, mientras que determinadas variables internas muestran una mayor asociación con la inflación no transable.

Estas asociaciones no constituyen evidencia de causalidad.

## 9. Metodología de pronóstico

Se desarrollaron tres estrategias de pronóstico:

1. Benchmark ingenuo basado en el último valor observado.
2. Modelo ARIMA(2,1,2).
3. Regresión dinámica directa con variables económicas rezagadas.

Se aplicaron pruebas ADF y KPSS para analizar la estacionariedad, además de las funciones ACF y PACF para estudiar la dependencia temporal.

La especificación ARIMA fue seleccionada mediante el criterio de información de Akaike (AIC), utilizando la muestra inicial de entrenamiento.

### División temporal

| Muestra | Período | Observaciones |
|---|---|---:|
| Entrenamiento inicial | Enero 2011 - Octubre 2023 | 154 |
| Evaluación | Noviembre 2023 - Octubre 2026 | 36 |
| Pronóstico futuro | Noviembre 2026 - Octubre 2027 | 12 meses |

La evaluación se realizó mediante una ventana expansiva, considerando 25 orígenes y doce horizontes de pronóstico.

En total, se generaron 300 pronósticos por modelo, alcanzando 900 pronósticos evaluados.

## 10. Resultados de la evaluación predictiva

| Modelo | MAE | RMSE | Sesgo |
|---|---:|---:|---:|
| Benchmark ingenuo | 0,602 | 0,776 | 0,244 |
| ARIMA(2,1,2) | 0,820 | 1,048 | 0,035 |
| Regresión dinámica | 1,415 | 2,051 | -0,939 |

Las métricas se expresan en puntos porcentuales.

El benchmark ingenuo presentó el menor error predictivo general y el menor RMSE en todos los horizontes evaluados.

Por esta razón, fue seleccionado como modelo principal de pronóstico.

Los resultados muestran que una mayor complejidad metodológica no necesariamente implica una mayor precisión predictiva.

![Evaluación predictiva](docs/figuras/12_rmse_horizontes.png)

## 11. Pronóstico final de inflación

El horizonte proyectado comprende desde noviembre de 2026 hasta octubre de 2027.

| Modelo | Pronóstico octubre 2027 |
|---|---:|
| Benchmark ingenuo (seleccionado) | 4,50% |
| ARIMA(2,1,2) | 5,21% |
| Regresión dinámica | 5,46% |
| Meta del Banco Central de Chile | 3,00% |

Los tres modelos proyectan una inflación superior a la meta del Banco Central hacia el final del horizonte.

El benchmark ingenuo proyecta una inflación constante de 4,50%, lo que representa una brecha de 1,50 puntos porcentuales respecto de la meta.

Esta trayectoria constante corresponde a la construcción del modelo y no implica que la inflación necesariamente se mantendrá en dicho nivel.

![Pronóstico final](docs/figuras/13_pronostico_final.png)

## 12. Dashboard en Python

El dashboard fue desarrollado mediante Matplotlib y generado automáticamente a partir de los datos y resultados del proyecto.

Integra los siguientes elementos:

- Evolución histórica de la inflación.
- Último dato disponible.
- Brecha respecto a la meta del Banco Central.
- Comparación de los componentes de la inflación.
- Pronósticos para los próximos doce meses.
- Intervalo de predicción del modelo ARIMA.
- Comparación de los errores predictivos.

![Monitor de inflación en Chile](dashboard/dashboard_inflacion.png)

El dashboard puede regenerarse ejecutando el notebook `05_modelos_pronostico.ipynb`.

## 13. Limitaciones del análisis

- Las correlaciones estadísticas no permiten establecer relaciones causales.
- Algunas series presentan rezagos de publicación y datos no disponibles.
- La evaluación utiliza las versiones actuales de las series históricas y no necesariamente las disponibles en tiempo real en cada origen.
- Los datos históricos pueden estar sujetos a revisiones por parte de las fuentes oficiales.
- El modelo ARIMA presenta autocorrelación residual en rezagos más amplios.
- Los modelos estimados no incorporan todos los posibles shocks económicos futuros.
- Los intervalos de predicción reportados corresponden exclusivamente al ARIMA y no al benchmark seleccionado.

Como posibles extensiones, se plantea evaluar modelos SARIMA, incorporar variables adicionales y analizar escenarios alternativos de inflación.

## 14. Desarrollo del proyecto

El trabajo se desarrolló progresivamente mediante los distintos hitos del semestre:

- **Hito 1:** planteamiento del problema económico, pregunta de investigación y planificación.
- **Hito 2:** extracción de datos, almacenamiento en SQLite, consultas SQL y análisis inicial.
- **Hito 3:** diagnóstico actualizado, modelos de pronóstico, evaluación predictiva y dashboard reproducible.

El historial de commits, ramas y pull requests permite consultar la evolución del proyecto y las contribuciones realizadas durante su desarrollo.

## 15. Alcance del trabajo

Este proyecto tiene fines exclusivamente académicos.

Los datos utilizados provienen del Banco Central de Chile y FRED. Los resultados obtenidos corresponden a estimaciones propias y no constituyen pronósticos oficiales ni recomendaciones de política económica.


## Validación y reproducibilidad del Hito 3

Como parte de la revisión final del proyecto, se realizaron dos comprobaciones independientes:

- **Marco Garrido:** verificación de la extracción de datos oficiales y del indicador de inflación de octubre de 2026.
- **Gonzalo Mendoza:** validación de las métricas de evaluación, los horizontes predictivos y las proyecciones finales.

La documentación de estas comprobaciones se encuentra en:

- [Prueba de reproducibilidad](docs/reproducibilidad_hito3.md)
- [Validación de modelos](docs/validacion_modelos_hito3.md)
- [Notebook de validación](notebooks/validacion_gonzalo.ipynb)

Para reproducir el análisis, se recomienda comenzar con una base de datos SQLite limpia y realizar la descarga mediante las APIs oficiales, sin utilizar el modo DEMO. La reproducción independiente completa de los modelos y el dashboard queda pendiente.
