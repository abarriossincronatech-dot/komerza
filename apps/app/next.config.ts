import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  reactStrictMode: true,
  transpilePackages: ["@komerza/domain", "@komerza/config", "@komerza/db", "@komerza/auth", "@komerza/ui"],
};

export default nextConfig;
