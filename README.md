# QARTA — Your menu. Digitally elevated.

## Links
- Customer menu: https://wadietaghzouti20-dot.github.io/qarta/
- Restaurant admin: https://wadietaghzouti20-dot.github.io/qarta/admin.html

## Save changes directly to GitHub
1. Create a fine-grained personal access token at https://github.com/settings/personal-access-tokens/new.
2. Set resource owner to the repository owner and repository access to **Only select repositories → qarta**.
3. Under Repository permissions, set **Contents → Read and write**. No other permission is needed.
4. Copy the token and paste it into the GitHub access token field in the admin page.
5. Edit the profile/menu and tap **Save & publish menu**. The admin reads the current menu.json SHA and commits the replacement directly through GitHub's Contents API.
6. GitHub Pages deploys the changed file. Refresh the customer menu after the Pages deployment finishes.

The token is held only in the admin page's JavaScript memory; it is not written to localStorage or included in the public source code. Clear the field or close the tab when finished. Anyone who obtains the token can write to the repository, so keep it private and revoke it if exposed.

## Included
- Premium dark responsive client menu and admin editor
- Search, categories, basket and quantity controls
- WhatsApp checkout handoff
- Restaurant profile and menu item editor
- Add, edit, hide, delete, import and direct GitHub publishing
- GitHub Pages hosting; no Supabase or Apps Script

## Important limits
- This is a GitHub-only static-site solution, not a multi-tenant SaaS backend.
- The configured admin writes only to `wadietaghzouti20-dot/qarta`. Do not give a restaurant client this template admin link/token. Each restaurant needs its own repository configuration and private token.
- GitHub Pages deployment is automatic after the commit, but it may take a short time before the public menu updates.
- Orders are handed off to WhatsApp; the customer must tap Send. There is no cloud order dashboard or order history.
- Validate restaurant information, prices, allergens, phone number and image rights before going live.
