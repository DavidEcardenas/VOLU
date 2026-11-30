# Requisitos no funcionales

| ID     | Requisito | Medida |
|--------|-----------|--------|
| RNF-01 | Persistencia local: los datos se guardan en el dispositivo sin servidor | 100 % de las funciones principales sin conexión, salvo los videos |
| RNF-02 | Portabilidad de datos: exportación e importación en un archivo único y legible | Importación sin pérdida de datos en pruebas |
| RNF-03 | Rendimiento: abrir el catálogo y registrar una serie debe sentirse inmediato | El catálogo abre en menos de 2 segundos |
| RNF-04 | Usabilidad: registrar una serie en pocos toques | Registrar una serie toma máximo 3 toques |
| RNF-05 | Privacidad: los datos no salen del teléfono salvo la consulta de videos | Sin envío de datos personales |
| RNF-06 | Mantenibilidad: arquitectura por capas con pruebas en la lógica de progreso | Pruebas unitarias del cálculo de progreso |