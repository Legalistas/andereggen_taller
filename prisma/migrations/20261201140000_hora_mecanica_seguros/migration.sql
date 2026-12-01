-- Valor acordado de la hora de mecánica con cada aseguradora (final, con IVA):
-- el presupuesto lo propone en Mecánica, que pasa a cotizarse por horas.

-- AlterTable
ALTER TABLE "InsuranceCompany" ADD COLUMN     "mechanicHourPrice" DECIMAL(14,2);
