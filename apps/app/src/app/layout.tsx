import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "KOMERZA Business",
  description: "Tu negocio, bajo control.",
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="es">
      <body>{children}</body>
    </html>
  );
}
