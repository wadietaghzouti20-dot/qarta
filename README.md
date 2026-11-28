# QARTA — Your menu. Digitally elevated.

QARTA is a premium, mobile-first QR menu and WhatsApp ordering template designed for restaurants, cafés and food businesses.

## Two separate links

- **Customer menu:** `https://wadietaghzouti20-dot.github.io/qarta/`
- **Restaurant admin:** `https://wadietaghzouti20-dot.github.io/qarta/admin.html`

## How this GitHub-only edition works

1. Customers browse the published `menu.json`, filter categories, search dishes and build a basket.
2. At checkout, the site creates a formatted order and opens WhatsApp to the restaurant's configured number. The customer reviews and taps Send.
3. The admin page edits the restaurant profile and menu in the browser.
4. The admin downloads the updated `menu.json` and uploads/replaces that file in the GitHub repository.
5. GitHub Pages publishes the change. No database, Supabase, Apps Script or paid API is required.

## First setup

1. Open the admin link.
2. Enter the real restaurant name, WhatsApp number in international format (digits only, e.g. `213...`), category and description.
3. Edit or delete the sample menu items and add the restaurant's real items, prices and optional image URLs.
4. Save the draft and download `menu.json`.
5. In the GitHub repository, upload/replace `menu.json` on the `main` branch.
6. Wait for GitHub Pages to deploy, then open the customer link and test an order.

## Important limitations — be transparent with clients

- GitHub Pages is static hosting. It does not provide a private database, secure admin authentication, a live multi-device dashboard or automatic order storage.
- The admin draft is stored in the current browser only. Download and upload `menu.json` to publish edits for all customers.
- Orders are handed off to WhatsApp. They are not saved in a QARTA cloud dashboard; the restaurant receives them only after the customer taps Send.
- Do not put passwords, private tokens or API secrets in this public repository.
- For each restaurant customer, create a separate copy/repository and GitHub Pages site, configure that restaurant's menu and WhatsApp number, and share its own client and admin URLs.
- Use real restaurant information and verify every price, allergen note, phone number and image before launch.

## Files

- `index.html` — customer-facing menu and checkout
- `admin.html` — restaurant admin editor
- `app.js` — menu rendering, basket and WhatsApp order generation
- `admin.js` — profile/menu editor and JSON export
- `styles.css` — responsive premium styling
- `menu.json` — published restaurant profile and menu data

QARTA · Your menu. Digitally elevated.
