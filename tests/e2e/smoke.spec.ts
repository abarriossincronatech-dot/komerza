import { test, expect } from "@playwright/test";

test("home loads (requires running app)", async ({ page }) => {
  await page.goto("/");
  await expect(page.getByRole("heading", { name: "KOMERZA Business" })).toBeVisible();
});
