# QARTA — Your menu. Digitally elevated.

Responsive QR-first restaurant menu and ordering website with a restaurant admin workspace.

## Features
- Customer menu with categories, search, item pricing and cart
- Dine-in, takeaway and delivery order submission
- Restaurant email/password login and profile setup
- Menu item create/edit/hide and image URL management
- Incoming order dashboard, status updates and sales summary
- English/French/Arabic language toggle and RTL layout
- Supabase PostgreSQL backend with Row Level Security
- Local demo preview when backend is not configured (local orders only)

## Connect the live backend (one-time)
1. Create a free project at https://supabase.com.
2. Open SQL Editor, paste and run `database.sql` from this repository.
3. In Project Settings → API, copy the Project URL and anon/public key.
4. Put both values in `config.js`. Never expose the service_role key.
5. Enable Email provider in Authentication. For testing, email confirmation can be temporarily disabled; for production, configure email delivery and keep verification enabled.
6. Add your GitHub Pages URL to Authentication → URL Configuration redirect URLs.
7. In GitHub repository Settings → Pages, deploy `main` from `/ (root)`.
8. Open the site → Restaurant login → Create account. Verify/sign in, create your restaurant profile, then add menu items.
9. Share the URL shown in Settings, with `?r=your-slug`, and generate a QR code for it.

## Files
- `index.html`: customer website and admin shell
- `styles.css`: responsive styling
- `app.js`: customer ordering and restaurant dashboard
- `config.js`: public Supabase URL/key configuration
- `database.sql`: PostgreSQL tables, indexes and row-level security

Orders are stored centrally only after Supabase is configured. Public visitors can submit orders but cannot read orders; restaurant owners can only access their own restaurant's orders. Test on a second device before taking real orders. Supabase quotas and free-tier availability may change. No passwords or service-role keys belong in this repository.