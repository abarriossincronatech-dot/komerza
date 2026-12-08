import { describe, expect, it } from "vitest";
import {
  addDecimals,
  fromMinorUnits,
  isDecimalString,
  multiplyAmountByRate,
  rescaleMinorUnits,
  subDecimals,
  toMinorUnits,
} from "./money.js";

describe("money decimal utils", () => {
  it("validates decimal strings", () => {
    expect(isDecimalString("0")).toBe(true);
    expect(isDecimalString("1234.56")).toBe(true);
    expect(isDecimalString("-0.01")).toBe(true);
    expect(isDecimalString("12.")).toBe(false);
    expect(isDecimalString("1e3")).toBe(false);
    expect(isDecimalString("NaN")).toBe(false);
  });

  it("converts to/from minor units", () => {
    expect(toMinorUnits("123.45", 2)).toBe(12345n);
    expect(toMinorUnits("-0.01", 2)).toBe(-1n);
    expect(fromMinorUnits(12345n, 2)).toBe("123.45");
    expect(fromMinorUnits(-1n, 2)).toBe("-0.01");
  });

  it("rejects over-precision without explicit rounding", () => {
    expect(() => toMinorUnits("1.999", 2)).toThrow();
  });

  it("adds and subtracts decimals", () => {
    expect(addDecimals("10.50", "0.25", 2)).toBe("10.75");
    expect(subDecimals("10.50", "0.25", 2)).toBe("10.25");
  });

  it("multiplies amount by rate with explicit scales", () => {
    // 100.00 USD * 36.50000000 VES/USD = 3650.00 VES
    const result = multiplyAmountByRate("100.00", 2, "36.50000000", 8, 2);
    expect(result).toBe("3650.00");
  });

  it("rounds half-up when shrinking scale", () => {
    expect(rescaleMinorUnits(125n, 3, 2)).toBe("0.13"); // 0.125 -> 0.13
    expect(rescaleMinorUnits(124n, 3, 2)).toBe("0.12");
  });

  it("does not use floating point for currency math (precision case)", () => {
    // classic float issue: 0.1 + 0.2 !== 0.3
    expect(addDecimals("0.10", "0.20", 2)).toBe("0.30");
  });
});
