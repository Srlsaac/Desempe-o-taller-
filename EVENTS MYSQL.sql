-- 1. EVT_CalcularInteresesMensuales: Calcula y aplica intereses mensuales en cuentas y créditos.

SET GLOBAL event_scheduler=ON ;

DELIMITER //
CREATE EVENT EVT_CalcularInteresesMensuales
ON SCHEDULE EVERY 1 MINUTE 
DO BEGIN

    UPDATE cuenta
    SET saldo = saldo + (saldo * tasa_interes / 100)
    WHERE estado = 'activa';
    
    UPDATE credito                                            
    SET saldo_actual = saldo_actual + (saldo_actual * tasa_interes / 100) 
    WHERE estado = 'vigente'; 
	 
	 END //               
DELIMITER ;  

SELECT * FROM cuenta   

SELECT * FROM credito 

-- 2. EVT_VerificarVencimientosPrestamos: Verifica préstamos con cuotas próximas a vencer.

DELIMITER //
CREATE EVENT prestamos_proximos_vencer 
ON SCHEDULE EVERY 1 MINUTE 
DO BEGIN 
	SELECT * FROM credito
	WHERE proximo_vencimiento <= CURRENT_TIMESTAMP + INTERVAL 30 DAY;
	END //
DELIMITER ;

-- 3. EVT_ActualizarClasificacionesRiesgo: Actualiza clasificaciones de riesgo de clientes.
DELIMITER //
CREATE EVENT actualizar_cliente 
ON SCHEDULE EVERY 1 MINUTE 
DO BEGIN 
	UPDATE cliente 
    SET clasificacion= 'T'
    WHERE clasificacion = 'B';
    END //
DELIMITER ;

-- 4. EVT_GenerarReportesRegulatarios: Genera reportes regulatorios periódicos.
	
	CREATE TABLE IF NOT EXISTS reporte_regulatorio (
    id            INT AUTO_INCREMENT PRIMARY KEY,  
    fecha         VARCHAR(255),                    
    total_creditos INT,                           
    total_cuentas  INT,                            
    total_transacciones INT                        
);
DROP EVENT EVT_GenerarReportesRegulatarios
 
DELIMITER //
CREATE EVENT EVT_GenerarReportesRegulatarios
ON SCHEDULE EVERY 1 MINUTE 
DO BEGIN           
    INSERT INTO reporte_regulatorio (  
        fecha,                         
        total_creditos,               
        total_cuentas,                
        total_transacciones           
    )
    VALUES (
    CURRENT_TIMESTAMP,
     (SELECT COUNT(*) FROM credito WHERE estado = 'vigente'),     
        (SELECT COUNT(*) FROM cuenta WHERE estado = 'activa'),        
        (SELECT COUNT(*) FROM transaccion WHERE estado = 'completada') 
    );
END //
DELIMITER ;

-- 5. EVT_MonitorearLimitesTarjetas: Monitorea y ajusta límites de tarjetas según comportamiento.

CREATE TABLE IF NOT EXISTS monitoreo_tarjetas (
    id              INT AUTO_INCREMENT PRIMARY KEY, 
    id_tarjeta      INT,                           
    fecha           VARCHAR(255),                  
    linea_credito_anterior INT,                     
    linea_credito_nueva    INT,                     
    observacion     VARCHAR(255)                    
);
  
DROP EVENT LIMITE_TARJETA

	DELIMITER //
CREATE EVENT LIMITE_TARJETA
ON SCHEDULE EVERY 1 MINUTE 
DO BEGIN 
    INSERT INTO monitoreo_tarjetas (
        id_tarjeta,              
        fecha,                  
        linea_credito_anterior, 
        linea_credito_nueva,     
        observacion              
    )
    SELECT 
        id_tarjeta,              
        CURRENT_TIMESTAMP,       
        linea_credito,           
        linea_credito * 1.10,   
        'Ajuste automatico'      
    FROM tarjeta
    WHERE estado = 'activa';     
END //
DELIMITER ;

SELECT * FROM monitoreo_tarjetas