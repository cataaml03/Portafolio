# Validación de Modelos y Resultados — Hito 3 Gonzalo Mendoza

## 1. Objetivo

El objetivo de esta validación es comprobar que los resultados de los modelos de pronóstico sean consistentes con los archivos generados en Python, el informe final y la presentación.

## 2. Validación de métricas

Se recalcularon las métricas MAE y RMSE utilizando los errores del archivo `evaluacion_modelos.csv`.

| Modelo | MAE | RMSE |
|---|---:|---:|
| Benchmark ingenuo | 0,602 | 0,776 |
| ARIMA | 0,820 | 1,048 |
| Regresión dinámica | 1,415 | 2,051 |

Los resultados obtenidos coinciden con las métricas presentadas en el informe final.

## 3. Validación de la evaluación predictiva

Se comprobó que la evaluación considera 25 orígenes de pronóstico, con 300 predicciones por modelo y un total de 900 pronósticos.

Asimismo, se verificó que:
- El benchmark ingenuo presenta el menor RMSE en los doce horizontes evaluados.
- Las fechas pronosticadas son posteriores a sus respectivos orígenes, respetando el orden temporal de los datos.
- Los intervalos de predicción reportados corresponden al modelo ARIMA.

## 4. Validación del pronóstico final

Se revisaron las proyecciones para octubre de 2027:

- **Benchmark ingenuo:** 4,50%.
- **ARIMA:** 5,21%.
- **Regresión dinámica:** 5,46%.

Los valores coinciden con los resultados presentados en el informe y la presentación.

## 5. Alcance y limitaciones de la validación

La comprobación se realizó utilizando los archivos CSV exportados por el proyecto (`docs/resultados/`). No se ejecutó nuevamente el pipeline completo de extracción y estimación de modelos.

## 6. Conclusión

Las comprobaciones realizadas respaldan la consistencia de los resultados exportados y la selección del benchmark ingenuo como modelo de pronóstico, debido a su menor error predictivo en todos los horizontes evaluados.

El código utilizado para esta validación se encuentra en `notebooks/validacion_gonzalo.ipynb`.