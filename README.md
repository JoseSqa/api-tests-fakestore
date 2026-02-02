# 🧪 Proyecto de Calidad de Software  
**Autor:** Jose Alejandro Correa Rodríguez  

---

## 📌 Descripción general

Este proyecto fue desarrollado como parte del Reto enviado de Banco de Bogota **aseguramiento de la calidad (QA)**, con el objetivo de:

1. Identificar y documentar bugs en una aplicación web.
2. Automatizar pruebas de servicios REST (API) usando Karate.
3. Analizar y evidenciar comportamientos esperados y no esperados del sistema, incluso cuando algunas pruebas no pasan.

El enfoque principal es **entender cómo responde el sistema**, no solo validar respuestas exitosas.

---

## 🐞 1. Encontrar Bugs (Pruebas Manuales)

### 🔗 Sitio evaluado
https://academybugs.com/find-bugs/

### 🎯 Objetivo
Revisar la aplicación web y **detectar la mayor cantidad de bugs posibles**, analizando:
- Funcionalidad
- Comportamiento inesperado
- Errores visuales o de validación

### 📄 Documentación de bugs

Cada bug encontrado se documenta en un archivo **Excel** con los siguientes campos:

- **Título**
- **Tipo**
- **Descripción**
- **Paso**
- **Nivel de criticidad** (Alta / Media / Baja)

### 🧾 Excel
Ubicado en la carpeta Punto 1

# 🤖 Automatización de APIs – FakeStore API

## 📌 Objetivo

Como parte del equipo de **Aseguramiento de la Calidad (QA)**, el objetivo de esta actividad es **validar el correcto funcionamiento de los servicios expuestos por una API pública**, asegurando que los endpoints respondan de forma adecuada ante distintos escenarios, tanto exitosos como negativos.

La API utilizada para esta automatización es:

🔗 https://fakestoreapi.com/docs

---

## 🧰 Herramientas utilizadas

- **Karate Framework** para automatización de pruebas API  
- **Maven** para gestión y ejecución del proyecto  
- **JUnit** para la ejecución de pruebas  
- **Java** como base del proyecto  

---

## 📂 Alcance de la automatización

Se desarrollaron pruebas automáticas que cubren los siguientes métodos HTTP:

- **GET** – Consulta de recursos
- **POST** – Creación de recursos
- **PUT** – Actualización de recursos
- **DELETE** – Eliminación de recursos

---

## ✅ Tipos de pruebas realizadas

### ✔️ Respuestas exitosas
- Validación de códigos de estado HTTP esperados (`200`, `201`, `400`, `401`)
- Verificación de la estructura del cuerpo de la respuesta
- Confirmación de datos devueltos por el servicio

### ❌ Respuestas fallidas (negativas)

Se valida alguna pruebas para los metodos donde se evidencio que fallan al no tener una response (`200`, `201`, `400`, `401`)
- Uso de **IDs inexistentes**
- Envío de **datos incompletos**
- Envío de **datos mal formateados**
- Inclusión de **campos adicionales no esperados**

---

## 📄 Lectura de datos desde archivos externos

Para los métodos **POST** y **PUT**, los cuerpos de las peticiones se leen desde archivos externos en formato **JSON**, lo que permite:

- Separar datos de prueba del código
- Reutilizar escenarios
- Facilitar el mantenimiento

---
## 📄 Comando utilizados
```lenguaje
mvn clean test
start .\target\karate-reports\karate-summary.html
```



## 📊 Evidencia de ejecución

### Reporte general de Karate
![Reporte de Karate](img/prueba1.png)
![Reporte de Karate](img/prueba2.png)
![Reporte de Karate](img/prueba3.png)

## 🐞 Evidencia de pruebas fallidas


![Error](img/prueba4.png)
![Error](img/prueba5.png)







