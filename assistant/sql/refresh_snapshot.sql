-- Run with dedicated refresh identity. Preserve existing table and IAM.
-- Atomic replacement of rows; abort if source empty or duplicate IDs.
CREATE TEMP TABLE nuevo AS
SELECT fecha_calculo, product_id, referencia, producto, proveedor, esquema,
 patron, abc, dem_diaria, pronostico_21d, fisico, pronosticado,
 uds_en_carritos, posicion, uds_sugeridas, dias_cobertura_tras_recibir,
 inventario_al, alerta, toca_pedir, CURRENT_TIMESTAMP() AS corte_asistente
FROM `data-tun-tun.compras_asistente.v_sugerencia_compra`;
ASSERT (SELECT COUNT(*) > 0 AND COUNT(*) = COUNT(DISTINCT product_id) FROM nuevo)
 AS 'Corte vacio o IDs duplicados';
BEGIN TRANSACTION;
DELETE FROM `data-tun-tun.prod_analytics.sugerencia_compra_asistente` WHERE TRUE;
INSERT INTO `data-tun-tun.prod_analytics.sugerencia_compra_asistente`
(fecha_calculo, product_id, referencia, producto, proveedor, esquema, patron, abc,
 dem_diaria, pronostico_21d, fisico, pronosticado, uds_en_carritos, posicion,
 uds_sugeridas, dias_cobertura_tras_recibir, inventario_al, alerta, toca_pedir, corte_asistente)
SELECT * FROM nuevo;
COMMIT TRANSACTION;
