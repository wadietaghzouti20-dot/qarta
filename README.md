# QARTA — Your menu. Digitally elevated.

## Two links
- Customer menu: https://wadietaghzouti20-dot.github.io/qarta/
- Restaurant admin: https://wadietaghzouti20-dot.github.io/qarta/admin.html

## Edit and publish correctly
1. Open the admin link and edit the profile or menu.
2. Edits are saved as a draft in that browser.
3. Tap **Download & open GitHub upload**. A fresh `menu.json` downloads and the GitHub upload page opens.
4. In GitHub, upload the downloaded `menu.json` and confirm replacing the existing file on the `main` branch.
5. Wait for GitHub Pages to deploy, then refresh the customer menu. It requests the menu JSON with a cache-busting URL so it fetches the current published version.
6. To continue from a file already downloaded, use **Import a menu.json file** in admin.

**Save is not Publish.** The admin editor cannot write to GitHub automatically without a private GitHub credential. Never place a personal access token in a public website. The upload confirmation is a deliberate GitHub security step.

## Included
- Premium dark responsive client menu and admin editor
- Search, categories, basket and quantity controls
- WhatsApp checkout handoff
- Restaurant profile and menu item editor
- Add, edit, hide, delete, import and export menu items
- GitHub Pages static hosting; no Supabase or Apps Script

## Honest technical limits
- GitHub Pages is static hosting: no secure login, database, live order dashboard or cloud order history.
- Admin drafts are browser-local. Publishing requires replacing `menu.json` in GitHub.
- Orders are handed to WhatsApp; customer must tap Send.
- For each restaurant client, make a separate repository/site copy and configure its own menu and WhatsApp number.
- Validate restaurant information, pricing, allergens, phone number and image rights before going live.
