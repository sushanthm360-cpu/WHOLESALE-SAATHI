# WHOLESALE SAATHI V1

Customer storefront, administrator portal and own delivery-agent portal on one Cloudflare Worker and D1 database.

## Routes
- / customer shopping
- /admin administrator portal
- /agent delivery agent portal
- /api/* shared backend

## Cloudflare deployment
1. Create a Cloudflare D1 database named wholesale-saathi-db.
2. Replace REPLACE_WITH_YOUR_D1_DATABASE_ID in wrangler.toml with its database ID.
3. Add Worker secrets JWT_SECRET and SETUP_SECRET (both long random values; never commit them).
4. Apply schema: npx wrangler d1 migrations apply wholesale-saathi-db --remote
5. Deploy: npx wrangler deploy
6. Create the first admin by sending POST /api/setup with JSON containing setup_secret, name, email and a unique password of at least 12 characters.
7. Remove/rotate SETUP_SECRET after admin setup.

## GitHub / Cloudflare Workers Builds
Connect this repository to Cloudflare Workers Builds. Root directory /. Build command: npm ci && npx wrangler deploy. Production branch: main. Confirm D1 binding DB points to wholesale-saathi-db.

## V1 scope and launch blockers
- Customer registration/login, product catalogue, cart, Karnataka checkout and order placement.
- Admin product creation, order viewing and agent assignment.
- Agent login, assigned order list and status updates.
- COD can be selected. UPI/card selections are placeholders and remain payment-pending until a payment provider, server-side verification and webhooks are configured.
- No live GPS tracking, OTP proof of delivery, route optimization, push notifications or refunds automation yet.
- Add actual product details, supplier data, images, stock, delivery charges, tax settings, support contacts, and published privacy/terms/returns policies before launch.
- Do not accept live orders until payment, security, inventory-race, privacy and compliance testing is complete.
