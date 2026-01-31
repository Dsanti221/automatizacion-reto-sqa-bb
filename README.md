## 🚀 RETO API SQA - BANCO BOGOTA -David Santiago Vallejo
Este proyecto contiene la automatización del reto propuesto para ingreso a banco de bogota.

---

## 🛠️ Tecnologías usadas
- Python 3.13
- Robot Framework 7.3.2
- SeleniumLibrary 6.7.1
- Selenium 4.35.0
- Patrón de diseño orientado a palabras clave.
---

## 📂 Estructura del proyecto
```
AutomatizacionReto/
│── .venv/                   # Entorno virtual de Python (PyCharm)
│── data/                    # Archivos JSON pára las pruebas
│── Reportes/                # Reportes y evidencias
│── Resources/               # Keywords y variables reutilizables
│    ├── keywords.robot
│    └── variables.robot
│── Test_Case_Back /         # Casos de prueba 
│    ├── delete_products.robot    # Contine los casos de prueba del metodo delete
│    ├── get_products.robot       # Contine los casos de prueba del metodo get
│    ├── post_products.robot      # Contine los casos de prueba del metodo post
│    ├── put_products.robot       # Contine los casos de prueba del metodo put
│       
│── requirements.txt          # Dependencias del proyecto
│── README.md                 # Este archivo
```

---

## ⚙️ Instalación

1. **Clonar el repositorio**
   ```bash
   git clone https://github.com/Dsanti221/automatizacion-reto-sqa-bb.git
   cd AutomatizacionReto
   ```

2. **Crear entorno virtual**
   ```bash
   python -m venv venv
   source venv/bin/activate      # Linux/Mac
   venv\Scripts\activate         # Windows
   ```

3. **Instalar dependencias**
   ```bash
   pip install -r requirements.txt
   ```
---

## ▶️ Ejecución de pruebas

### 🔹 Reporte General – Test_Case_Back
```bash
robot -d Reportes Test_Case_Back
```

### 🔹 Reporte Individual – Por ejemplo solo los test case de get
```bash
robot -d Reportes Test_Case_Back/get_products.robot
```
---

## 📊 Reportes y evidencias
Después de cada ejecución se generan automáticamente en las carpetas `Reportes`:  
- `log.html` → detalle paso a paso.  
- `report.html` → resumen de ejecución.  
- `output.xml` → salida técnica.  

Te recomiendo Abrir el archivo `report.html` en el navegador para revisar resultados detalladamente.

---
## 💡 Notas
- Proyecto desarrollado y probado en **PyCharm**.
---

## 👨‍💻 Autor
- Cualquier pregunta no dudes en contactarme
- **ING.DAVID SANTIAGO VALLEJO GAITAN**  
Analista de automatizacion SQA
- david2vallejo@gmail.com