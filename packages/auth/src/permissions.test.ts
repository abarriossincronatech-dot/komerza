import { describe, expect, it } from "vitest";
import { PERMISSIONS, hasPermission, requirePermission } from "./permissions.js";

describe("RBAC permissions", () => {
  it("checks permission presence", () => {
    expect(hasPermission([PERMISSIONS.TENANT_READ], PERMISSIONS.TENANT_READ)).toBe(true);
    expect(hasPermission([PERMISSIONS.TENANT_READ], PERMISSIONS.TENANT_UPDATE)).toBe(false);
  });

  it("throws when required permission is missing", () => {
    expect(() => requirePermission([], PERMISSIONS.AUDIT_READ)).toThrow(/Forbidden/);
  });
});
