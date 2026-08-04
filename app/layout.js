import "./globals.css";

export const metadata = {
  title: "TPM Fellowships",
  description: "Fellowship dues tracking for TPM",
};

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
