# WebTally v2 — Business Workspace

Responsive, installable PWA prototype built with vanilla HTML, CSS and JavaScript.

## Features
- Dashboard: sales income, expenses, net movement and invoice balance due
- Sales, purchases, other income and expense transactions
- Customer and supplier directory
- Sales invoices with multiple line items
- Unpaid, partial and paid invoice statuses
- Record invoice payments into transaction history
- Print invoices or save as PDF using browser print
- Business profile, JSON backup/export
- Responsive layout and offline app-shell caching

## Publish on GitHub Pages
1. Create a repository (for example `webtally`).
2. Upload every file in this folder to the repository root: `index.html`, `manifest.webmanifest`, `sw.js`, `icon.svg`, and `README.md`.
3. Go to Settings → Pages.
4. Select Deploy from a branch, branch `main`, folder `/(root)`, then Save.
5. Open the published URL shown by GitHub Pages.

## Install as a PWA
Open the HTTPS GitHub Pages URL in Chrome. Use the browser menu and choose Install app or Add to Home screen when offered.

## Limitations
This is a prototype, not certified accounting software. Data is stored in localStorage in one browser profile and does not sync between devices. Clearing browser data can erase records; export JSON backups regularly. No login, cloud database, GST/tax calculation, bank reconciliation or multi-user permissions. Do not use as the sole source of real business accounts.
