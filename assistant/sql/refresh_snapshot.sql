-- Execute only using a dedicated authorized deployment identity.
-- Refresh after successful upstream inventory synchronization.
CREATE OR REPLACE TABLE `data-tun-tun.prod_analytics.sugerencia_compra_asistente`
CLUSTER BY referencia, product_id AS
SELECT fecha_calculo, product_id, referencia, producto, proveedor, esquema, patron, abc, dem_diaria, pronostico_21d, fisico, pronosticado, uds_en_carritos, posicion, uds_sugeridas, dias_cobertura_tras_recibir, inventario_al, alerta, toca_pedir, CURRENT_TIMESTAMP() AS corte_asistente FROM `data-tun-tun.prod_analytics.sugerencia_compra`;
