// Sin dependencias: lo usan la importación de ARCA (server) y el tablero de KPIs (cliente).
/** Importe en formato argentino ("$ 1.234,56", "-", 1234.56) a número. */
export function importe(v: unknown): number {
  if (typeof v === "number") return v;
  const s = String(v ?? "")
    .replace(/[$\s ]/g, "")
    .trim();
  if (s === "" || s === "-") return 0;
  const n = Number(
    s.includes(",") ? s.replace(/\./g, "").replace(",", ".") : s,
  );
  if (!Number.isFinite(n)) throw new Error(`importe inválido "${String(v)}"`);
  return n;
}
