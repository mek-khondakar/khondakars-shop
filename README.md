# Khondakar's Shop — খন্দাকার শপ

Responsive Bengali ecommerce storefront by MD. Emran Khondakar. Browser cart, wishlist, filtering, checkout, persistent D1 product inventory and order records, owner-only admin dashboard. Cash on delivery; payment gateway not activated (requires a merchant account and verified payment integration).

## Run/build
- Node.js 22+: `npm test`, then `npm run build`.
- Deploy `dist/server/index.js` as a Cloudflare Worker; configure D1 binding `DB`; apply `drizzle/0000_schema.sql` as ordered migration using the hosting system.
- The application seeds an example catalog once. Set real prices, stock and product details before fulfilling orders. Admin route: `/admin`, via Sites-managed ChatGPT authentication; the backend checks the authenticated user against the secret `ADMIN_EMAIL`. This trusted header flow is specific to Sites; when deploying elsewhere, implement and verify a trusted authentication gateway rather than accepting arbitrary headers. Do not expose secrets or customer data in Git.
- Sample photography is AI-generated and stored as compressed base64 WebP in `storefront/assets.json`.
- Admin can create/edit/archive products, see orders, update status and export orders. Cancelling restores reserved inventory. No online charges are made.

Live site: https://matir-haat-emran.uttara-unive-8164.chatgpt.site

## Bengali / English
Visitors can switch between বাংলা and EN in the header. Their saved language applies to the storefront and admin UI. Existing sample products have built-in English translations; the admin product form accepts names and units in both languages. Apply the appended translation migration before deploying the new Worker. Existing inventory and orders are retained.

## Store customization and customer experience
- Owner-only **Website settings**: bilingual store name and homepage copy, five accessible color themes, logo/banner uploads, optional public business contacts, delivery fees, free-delivery threshold, and pause/resume ordering.
- Product editor: bilingual details, stock, price, archival, and custom JPG/PNG/WebP upload (max 5 MB). R2 binding `BUCKET` stores uploaded images; the public media route accepts only generated image keys, never arbitrary paths.
- Customers can view product details, filter stocked products, use a mobile navigation bar, and track orders using the order ID and original phone number. Tracking exposes only order ID, status, date and total.
- The admin product and order tables have search and filters. Store settings, products, and orders remain in D1. No customer records or credentials are included in the repository.
- `npm test` builds the Worker and exercises isolated SQLite/R2 mocks for orders, images, settings, inventory and authorization. For external deployments, configure R2 binding `BUCKET` and the trusted authentication gateway in addition to D1. Apply subsequent numbered migrations in sequence. Actual payments still require an authorized merchant integration.
