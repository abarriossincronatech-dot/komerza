export type UUID = string;

export type TenantStatus = "active" | "suspended" | "trial" | "inactive";
export type MembershipStatus = "active" | "invited" | "disabled";

export interface Tenant {
  id: UUID;
  name: string;
  status: TenantStatus;
  countryCode: string; // e.g. VE
  timezone: string;
  defaultCurrency: string; // VES
}

export interface Branch {
  id: UUID;
  tenantId: UUID;
  name: string;
  isActive: boolean;
}

export interface UserProfile {
  id: UUID;
  email: string;
  fullName: string;
  isPlatformAdmin: boolean;
}

export interface Membership {
  id: UUID;
  tenantId: UUID;
  userId: UUID;
  branchId?: UUID | null;
  status: MembershipStatus;
}

export interface Role {
  id: UUID;
  tenantId: UUID;
  name: string;
  description?: string | null;
}

export interface Permission {
  id: UUID;
  key: string; // e.g. "sales.create"
  description?: string | null;
}

export interface AuditEvent {
  id: UUID;
  tenantId?: UUID | null;
  actorUserId?: UUID | null;
  action: string;
  entity: string;
  entityId?: UUID | null;
  before?: unknown;
  after?: unknown;
  metadata?: Record<string, unknown>;
  createdAt: string;
}

export interface ExchangeRate {
  id: UUID;
  tenantId: UUID;
  baseCurrency: string;
  quoteCurrency: string;
  /** decimal string, high precision (e.g. 8 decimals) */
  rate: string;
  source: string;
  effectiveAt: string;
  createdAt: string;
}
