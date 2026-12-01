/**
 * Valores acordados de una aseguradora que llegan en el body (ver
 * `InsuranceCompany.paintPanelPrice` / `sheetDayPrice` / `mechanicHourPrice`):
 * número ≥ 0, o null / "" para sacarlo. Los que no vienen no se tocan.
 */
const CAMPOS = ["paintPanelPrice", "sheetDayPrice", "mechanicHourPrice"] as const;
type Campo = (typeof CAMPOS)[number];

export function leerPreciosAcordados(
  body: Record<Campo, unknown>,
): { data: Partial<Record<Campo, number | null>> } | { error: string } {
  const data: Partial<Record<Campo, number | null>> = {};
  for (const campo of CAMPOS) {
    const v = body[campo];
    if (v === undefined) continue;
    if (v === null || v === "") {
      data[campo] = null;
      continue;
    }
    const n = Number(v);
    if (!Number.isFinite(n) || n < 0 || n > 1e12) {
      return { error: "Valor acordado inválido" };
    }
    data[campo] = Math.round(n * 100) / 100;
  }
  return { data };
}
