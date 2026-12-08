// RBAC base (Etapa 1). Server-side checks must use this before mutating business data.

export const PERMISSIONS = {
  TENANT_READ: "tenant.read",
  TENANT_UPDATE: "tenant.update",
  BRANCH_READ: "branch.read",
  BRANCH_WRITE: "branch.write",
  USER_READ: "user.read",
  USER_WRITE: "user.write",
  ROLE_READ: "role.read",
  ROLE_WRITE: "role.write",
  SETTINGS_READ: "settings.read",
  SETTINGS_WRITE: "settings.write",
  EXCHANGE_RATE_READ: "exchange_rate.read",
  EXCHANGE_RATE_WRITE: "exchange_rate.write",
  AUDIT_READ: "audit.read",
} as const;

export type PermissionKey = (typeof PERMISSIONS)[keyof typeof PERMISSIONS];

export function hasPermission(userPermissions: readonly string[], required: PermissionKey): boolean {
  return userPermissions.includes(required);
}

export function requirePermission(userPermissions: readonly string[], required: PermissionKey): void {
  if (!hasPermission(userPermissions, required)) {
    throw new Error(`Forbidden: missing permission ${required}`);
  }
}
