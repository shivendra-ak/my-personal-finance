# Money Ledger

A lightweight, responsive personal-finance tracker built with HTML, CSS and vanilla JavaScript. Track income, expenses, budgets, savings goals and recurring transactions; review charts and export reports.

## Features

- Monthly dashboard with income, expenses, savings, available balance and savings rate.
- Transaction management with categories, payment methods, notes and optional account/subcategory fields.
- Search and filters, plus CSV export.
- Monthly category budgets with progress indicators and prior-month copying.
- Savings goals and recurring income/expense entries.
- Monthly and yearly summaries, Excel workbooks and PDF statements.
- Light/dark theme and selectable currency (INR, USD, EUR, GBP and AED).
- Browser-only local storage, or Supabase with email/password authentication.

## Run locally

No build step is required.

1. Clone or download this repository.
2. Open `index.html` in a modern browser.

With the Supabase settings left blank, the app runs in device-only mode. Data stays in that browser's local storage; it is not synced across devices and clearing browser storage can erase it.

## Enable Supabase sync

1. Create a Supabase project.
2. Open the SQL Editor and run [supabase/schema.sql](supabase/schema.sql).
3. In `index.html`, set `SUPABASE_URL` to your project URL and `SUPABASE_KEY` to the project's publishable/anon key.
4. Host the static files over HTTPS, then configure the Supabase Auth site URL and allowed redirect URLs for your deployed site.
5. Open the app and create an account.

**Security:** Never put a Supabase `service_role` or secret key in browser code. The schema enables row-level security and scopes each row to the authenticated user. Keep the policies enabled. For a public deployment, configure appropriate Supabase Auth email settings and production redirect URLs.

## Project structure

```text
.
├── index.html          # App UI, styles and application logic
├── README.md           # Setup and usage guide
└── supabase/
    └── schema.sql      # Tables, indexes and row-level security policies
```

## Data and privacy notes

- Browser-only mode stores records in local storage on the current browser profile.
- Supabase mode stores data in your own Supabase project and uses authenticated-user row-level security.
- Export a JSON backup from Settings regularly. CSV, XLSX and PDF exports are also available.
- The app loads Chart.js, ExcelJS, jsPDF, jsPDF-AutoTable, Supabase JS and Manrope from public CDNs; an internet connection is needed for those assets.

## Current limitations

- This is a single-page static app; it has no server-side API or automated test suite yet.
- Browser-only data is not encrypted by this app and should not be treated as a secure vault.
- The app's financial insights are simple estimates, not financial advice.

## License

No license is currently specified. Add a license file before inviting reuse or redistribution.
