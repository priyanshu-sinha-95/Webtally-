# WebTally

A small, responsive business ledger prototype built with plain HTML, CSS and JavaScript.

## Features
- Business dashboard: income, expenses, net balance and entry count
- Add income and expense transactions
- Categories, dates and optional notes
- Transaction list with type filter and delete
- Expense category breakdown
- Export transactions as CSV
- Saves data in the current browser using localStorage

## Run locally
Open `index.html` in a browser. No build tools or dependencies are required.

## Publish with GitHub Pages
1. Sign in to GitHub and create a new **public** repository, for example `webtally`.
2. Upload `index.html` and this `README.md` to the repository root (the top level).
3. Open the repository's **Settings → Pages**.
4. Under **Build and deployment**, choose **Deploy from a branch**.
5. Select branch **main** and folder **/(root)**, then press **Save**.
6. Wait a minute or two. GitHub will show the published URL in the Pages section, usually:
   `https://YOUR-USERNAME.github.io/webtally/`
7. Open that URL to use the app.

## Important limitations
This is a learning prototype, not a complete accounting or tax product. Data is stored only in the browser on that device and browser profile. Clearing browser data can erase it. There is no login, cloud sync, multi-user access, invoice system, GST handling, bank reconciliation, or server-side backup. Do not use it as the sole record system for real business accounts.
