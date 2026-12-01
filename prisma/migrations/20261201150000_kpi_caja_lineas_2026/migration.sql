-- Facturación Línea 1 y Línea 2, enero a octubre 2026, de las planillas:
--   Línea 1 = TOTAL FACTURAS LÍNEA 1 (planilla de facturación, ya sin IVA).
--   Línea 2 = TOTAL de la planilla Ventas V2 (sin IVA).
-- Van como corrección a mano del KPI: en esos meses reemplazan al valor
-- calculado, y Facturación del mes pasa a ser su suma. Solo datos.
INSERT INTO "MonthlyKpiEntry" ("id", "metricKey", "year", "month", "value", "notes", "createdAt", "updatedAt")
SELECT gen_random_uuid()::text, k, 2026, m, v,
  CASE WHEN k = 'caja.facturacion_l1' THEN 'Planilla de facturación Línea 1' ELSE 'Planilla Ventas V2' END,
  NOW(), NOW()
FROM (VALUES
  ('caja.facturacion_l1', 1, 50213392.23),
  ('caja.facturacion_l2', 1, 14687360.00),
  ('caja.facturacion_l1', 2, 87457348.50),
  ('caja.facturacion_l2', 2, 40400239.00),
  ('caja.facturacion_l1', 3, 89375115.43),
  ('caja.facturacion_l2', 3, 24846000.00),
  ('caja.facturacion_l1', 4, 69230721.41),
  ('caja.facturacion_l2', 4, 30287348.00),
  ('caja.facturacion_l1', 5, 60218064.49),
  ('caja.facturacion_l2', 5, 35981400.00),
  ('caja.facturacion_l1', 6, 63822332.13),
  ('caja.facturacion_l2', 6, 40641561.00),
  ('caja.facturacion_l1', 7, 73244007.74),
  ('caja.facturacion_l2', 7, 39939495.00),
  ('caja.facturacion_l1', 8, 80256061.22),
  ('caja.facturacion_l2', 8, 37202434.00),
  ('caja.facturacion_l1', 9, 71224287.73),
  ('caja.facturacion_l2', 9, 57324326.00),
  ('caja.facturacion_l1', 10, 136761284.41),
  ('caja.facturacion_l2', 10, 45246909.00)
) AS t(k, m, v)
ON CONFLICT ("metricKey", "year", "month")
DO UPDATE SET "value" = EXCLUDED."value", "notes" = EXCLUDED."notes", "updatedAt" = NOW();
