# Prueba de reproducibilidad del Hito 3

**Responsable:** Marco Andrés Garrido Ahumada  
**Fecha:** 29 de noviembre de 2026  
**Rama:** `marco-reproducibilidad-hito3`

## 1. Objetivo

El objetivo de esta prueba fue comprobar la reproducibilidad del Hito 3 desde un computador distinto al utilizado originalmente para desarrollar el proyecto, verificando la descarga de datos, la ejecución de los notebooks y los resultados de los modelos de pronóstico de inflación.

## 2. Entorno de ejecución

- Sistema operativo: Windows.
- Editor de código: Visual Studio Code.
- Versión de Python del kernel: 3.13.17.
- Entorno virtual: `.venv`.
- Control de versiones: Git.
- Fuentes de información: Banco Central de Chile y FRED.

## 3. Procedimiento realizado

Se trabajó sobre una copia local del repositorio correspondiente a la rama `hito-3`, utilizando una rama independiente denominada `marco-reproducibilidad-hito3`.

Se utilizaron las dependencias del proyecto y un archivo `.env` para configurar las credenciales de acceso a las fuentes oficiales.

Durante la ejecución inicial de los notebooks se detectaron diferencias entre los resultados locales y los resultados esperados del proyecto, particularmente en los valores de inflación.

Para investigar esta situación, se revisó la consulta SQL y se identificó la existencia de un modo DEMO que permite generar datos sintéticos.

Posteriormente, se realizó un respaldo de la base de datos local y se ejecutó nuevamente la descarga mediante las APIs oficiales, utilizando el siguiente comando:

```bash
python src/carga_db.py --desde 2010-01-01 --hasta 2026-10-31
```

La descarga se completó correctamente, sin utilizar el parámetro `--demo`.

## 4. Resultados obtenidos

| Indicador | Resultado esperado | Resultado obtenido |
|---|---|---|
| Series económicas | 12 | 12 |
| Observaciones descargadas | 10.391 | 10.391 |
| Observaciones almacenadas | 10.391 | 10.760 |
| Inflación de octubre de 2026 | 4,50 % | 4,50 % |
| Modelo seleccionado | Benchmark ingenuo | Pendiente de validación |
| MAE | 0,602 | Pendiente de validación |
| RMSE | 0,776 | Pendiente de validación |
| Pronóstico a octubre de 2027 | 4,50 % | Pendiente de validación |
| Dashboard | Generación correcta | Pendiente de validación final |

El valor de inflación correspondiente a octubre de 2026 fue comprobado directamente mediante una consulta a la base de datos SQLite, obteniendo un resultado de 4,50 %, coincidente con el valor esperado.

## 5. Problemas encontrados

### 5.1. Diferencias en los datos iniciales

Durante las primeras ejecuciones se observaron valores de inflación distintos a los esperados.

Una posible explicación es la presencia de datos sintéticos generados mediante el modo DEMO. Sin embargo, no se logró confirmar de manera definitiva el origen de estos registros.

### 5.2. Observaciones adicionales en la base de datos

Aunque la descarga oficial informó la carga o actualización de 10.391 observaciones, una consulta directa a la base de datos mostró un total de 10.760 registros.

Esto representa una diferencia de 369 observaciones adicionales.

También se identificaron registros correspondientes a noviembre de 2026, fuera del período solicitado para la descarga oficial.

Estos resultados indican que la actualización de los datos no eliminó todos los registros previamente almacenados.

### 5.3. Bloqueo de la base de datos

Se realizó un respaldo de la base de datos original fuera del repositorio.

Posteriormente, se intentó mover la base de datos actual para generar una nueva desde cero. Sin embargo, Windows impidió realizar esta operación debido a que el archivo estaba siendo utilizado por otro proceso.

Por este motivo, no fue posible completar la regeneración de una base de datos limpia durante esta etapa de la prueba.

## 6. Resguardo del repositorio

Las pruebas se realizaron localmente en una rama independiente.

Las modificaciones generadas durante la ejecución de los notebooks, gráficos, archivos CSV y demás resultados no forman parte de esta contribución.

Tampoco se incluyen bases de datos, credenciales ni el archivo `.env`.

## 7. Conclusión

La prueba permitió comprobar parcialmente la reproducibilidad del Hito 3.

Se logró descargar correctamente las 12 series económicas mediante las APIs oficiales, obtener las 10.391 observaciones informadas por el proceso de carga y verificar que la inflación de octubre de 2026 corresponde al 4,50 % esperado.

Sin embargo, la presencia de registros adicionales en la base de datos local y el bloqueo del archivo impidieron completar la validación bajo condiciones equivalentes a una ejecución desde cero.

Por lo tanto, queda pendiente generar una base de datos limpia y ejecutar nuevamente los notebooks para verificar la selección del modelo, las métricas de evaluación, el pronóstico final y la generación del dashboard.

Los resultados presentados corresponden a las comprobaciones efectivamente realizadas, sin modificar artificialmente los valores obtenidos para hacerlos coincidir con los resultados esperados.