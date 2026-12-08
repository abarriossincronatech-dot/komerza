/**
 * Money utilities.
 * RULE: Never use JS float for monetary values. Use decimal strings or integer minor units.
 */

export type CurrencyCode = string; // ISO-like code, e.g. 'VES', 'USD'

export interface Money {
  /** Decimal string, e.g. "1234.56". Never a float. */
  amount: string;
  currency: CurrencyCode;
}

const DECIMAL_RE = /^-?\d+(\.\d+)?$/;

export function isDecimalString(value: string): boolean {
  return DECIMAL_RE.test(value);
}

export function assertDecimalString(value: string, label = "value"): string {
  if (!isDecimalString(value)) {
    throw new Error(`${label} must be a decimal string, got: ${value}`);
  }
  return value;
}

/** Parse decimal string to integer minor units (scale = number of decimals). */
export function toMinorUnits(amount: string, scale: number): bigint {
  assertDecimalString(amount, "amount");
  if (!Number.isInteger(scale) || scale < 0) throw new Error("scale must be integer >= 0");
  const negative = amount.startsWith("-");
  const raw = negative ? amount.slice(1) : amount;
  const parts = raw.split(".");
  const whole = parts[0] ?? "0";
  const frac = parts[1] ?? "";
  if (frac.length > scale) {
    throw new Error(`amount ${amount} exceeds scale ${scale}; round explicitly before storing`);
  }
  const padded = (whole + frac.padEnd(scale, "0")).replace(/^0+(?=\d)/, "") || "0";
  const n = BigInt(padded);
  return negative ? -n : n;
}

/** Convert integer minor units to decimal string. */
export function fromMinorUnits(units: bigint, scale: number): string {
  if (!Number.isInteger(scale) || scale < 0) throw new Error("scale must be integer >= 0");
  const negative = units < 0n;
  const abs = negative ? -units : units;
  const s = abs.toString().padStart(scale + 1, "0");
  const whole = s.slice(0, s.length - scale);
  const frac = s.slice(s.length - scale);
  const out = scale === 0 ? whole : `${whole}.${frac}`;
  return negative ? `-${out}` : out;
}

/** Add two decimal strings at same scale. */
export function addDecimals(a: string, b: string, scale: number): string {
  return fromMinorUnits(toMinorUnits(a, scale) + toMinorUnits(b, scale), scale);
}

/** Subtract b from a at same scale. */
export function subDecimals(a: string, b: string, scale: number): string {
  return fromMinorUnits(toMinorUnits(a, scale) - toMinorUnits(b, scale), scale);
}

/** Multiply amount by rate. amountScale/rateScale define precision; resultScale defines output. */
export function multiplyAmountByRate(
  amount: string,
  amountScale: number,
  rate: string,
  rateScale: number,
  resultScale: number,
): string {
  const a = toMinorUnits(amount, amountScale);
  const r = toMinorUnits(rate, rateScale);
  const raw = a * r; // scale = amountScale + rateScale
  const totalScale = amountScale + rateScale;
  return rescaleMinorUnits(raw, totalScale, resultScale);
}

/** Rescale integer minor units (half-up rounding when shrinking). */
export function rescaleMinorUnits(units: bigint, fromScale: number, toScale: number): string {
  if (toScale === fromScale) return fromMinorUnits(units, toScale);
  if (toScale > fromScale) {
    const factor = 10n ** BigInt(toScale - fromScale);
    return fromMinorUnits(units * factor, toScale);
  }
  // shrink with half-up rounding
  const diff = fromScale - toScale;
  const factor = 10n ** BigInt(diff);
  const negative = units < 0n;
  const abs = negative ? -units : units;
  const q = abs / factor;
  const rem = abs % factor;
  const rounded = rem * 2n >= factor ? q + 1n : q;
  const signed = negative ? -rounded : rounded;
  return fromMinorUnits(signed, toScale);
}
