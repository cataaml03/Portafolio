# Prueba de reproducibilidad del Hito 3

**Responsable:** Marco Andrés Garrido Ahumada  
**Fecha:** 29 de noviembre de 2026  
**Rama:** `marco-reproducibilidad-hito3`

## 1. Objetivo

Comprobar la reproducibilidad del proceso de extracción y almacenamiento de datos del Hito 3 desde un computador diferente al utilizado originalmente.

## 2. Entorno de ejecución

- Sistema operativo: Windows.
- Editor: Visual Studio Code.
- Python: 3.13.17.
- Entorno virtual: `.venv`.
- Fuentes de información: Banco Central de Chile y FRED.

## 3. Procedimiento

Se utilizó una copia local del repositorio, instalando las dependencias y configurando las credenciales mediante el archivo `.env`.

La extracción de datos oficiales se realizó mediante el siguiente comando:

```bash
python src/carga_db.py --desde 2010-01-01 --hasta 2026-10-31
```

## 4. Resultados

| Indicador | Resultado esperado | Resultado obtenido |
|---|---:|---:|
| Series económicas | 12 | 12 |
| Observaciones descargadas | 10.391 | 10.391 |
| Inflación de octubre de 2026 | 4,50% | 4,50% |

El indicador de inflación fue comprobado directamente mediante una consulta a la base de datos SQLite.

## 5. Observaciones técnicas

Durante la prueba se identificó la importancia de utilizar una base de datos limpia al iniciar el proceso de reproducción.

La base local conservaba 369 registros adicionales provenientes de ejecuciones anteriores, incluyendo observaciones posteriores al período de estudio. Un bloqueo del archivo SQLite impidió completar su regeneración desde cero.

Por ello, se recomienda iniciar la reproducción con una base de datos nueva y utilizar exclusivamente las fuentes oficiales, sin activar el modo DEMO.

## 6. Conclusión

La prueba independiente permitió verificar el acceso a las fuentes oficiales, la descarga de las doce series económicas y la consistencia del indicador de inflación de octubre de 2026.

La reproducción independiente de los modelos y del dashboard quedó pendiente, mientras que la consistencia de los resultados predictivos fue comprobada mediante la validación de los archivos exportados, documentada en `docs/validacion_modelos_hito3.md`.

Las pruebas se realizaron localmente, sin modificar los resultados definitivos del proyecto ni incorporar bases de datos o credenciales al repositorio.