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
