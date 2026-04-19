#  BankSys - Eventos MySQL

##  Descripción General

Este módulo contiene los eventos programados del sistema BankSys. Los eventos se ejecutan automáticamente en intervalos definidos para mantener actualizados los datos del sistema bancario.

---

##  Requisitos previos

Antes de ejecutar cualquier evento es necesario activar el programador de eventos:

```sql
SET GLOBAL event_scheduler = ON;
```

---

##  Estructura del Repositorio

```
 repositorio
    sucursal.sql          -- Base de datos principal
    eventos.sql           -- Eventos programados
    README.md             -- Documentación
```

---

##  Módulos Implementados

### Eventos Programados

| Evento | Descripción | Frecuencia |
|--------|-------------|------------|
| `EVT_CalcularInteresesMensuales` | Calcula y aplica intereses en cuentas y créditos | Cada minuto |
| `prestamos_proximos_vencer` | Verifica préstamos con cuotas próximas a vencer | Cada minuto |
| `actualizar_cliente` | Actualiza clasificaciones de riesgo de clientes | Cada minuto |
| `EVT_GenerarReportesRegulatarios` | Genera reportes regulatorios periódicos | Cada minuto |
| `LIMITE_TARJETA` | Monitorea y ajusta límites de tarjetas según comportamiento | Cada minuto |

---

##  Instrucciones de Uso

### Pasos para ejecutar

1. Abrir HeidiSQL y conectarse al servidor
2. Asegurarse de tener la base de datos `sucursal` creada
3. Activar el programador de eventos con `SET GLOBAL event_scheduler = ON`
4. Cargar y ejecutar el archivo `eventos.sql`
5. Verificar los eventos con `SHOW EVENTS;`

---

##  Detalle de cada Evento

### 1. EVT_CalcularInteresesMensuales
Aplica los intereses mensuales a las cuentas activas y créditos vigentes.
```sql
-- Verifica los resultados
SELECT * FROM cuenta;
SELECT * FROM credito;
```

### 2. EVT_VerificarVencimientosPrestamos
Consulta los créditos cuyo próximo vencimiento es en los próximos 30 días.
```sql
-- Verifica los préstamos próximos a vencer
SELECT * FROM credito
WHERE proximo_vencimiento <= CURRENT_TIMESTAMP + INTERVAL 30 DAY;
```

### 3. EVT_ActualizarClasificacionesRiesgo
Actualiza la clasificación de los clientes según su nivel de riesgo.
```sql
-- Verifica las clasificaciones actualizadas
SELECT * FROM cliente;
```

### 4. EVT_GenerarReportesRegulatarios
Genera un reporte periódico con el total de créditos, cuentas y transacciones. Los reportes se guardan en la tabla `reporte_regulatorio`.
```sql
-- Verifica los reportes generados
SELECT * FROM reporte_regulatorio;
```

### 5. EVT_MonitorearLimitesTarjetas
Monitorea y ajusta los límites de las tarjetas activas aumentando un 10%. Los registros se guardan en la tabla `monitoreo_tarjetas`.
```sql
-- Verifica el monitoreo de tarjetas
SELECT * FROM monitoreo_tarjetas;
```

---

##  Autor

Estudiante: Isaac  
Curso: Base de Datos Avanzado  
Fecha: 2026
