export const KOMERZA_DEFAULT_CURRENCY = "VES" as const;
export const SUPPORTED_INITIAL_CURRENCIES = ["VES", "USD"] as const;

export const TENANT_STATUSES = ["active", "suspended", "trial", "inactive"] as const;
export const MEMBERSHIP_STATUSES = ["active", "invited", "disabled"] as const;

export const SYSTEM_ROLES = {
  OWNER: "owner",
  ADMIN: "admin",
  CASHIER: "cashier",
  WAREHOUSE: "warehouse",
} as const;

export type SystemRole = (typeof SYSTEM_ROLES)[keyof typeof SYSTEM_ROLES];
