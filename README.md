# AUVYRON — Luxury Watch Boutique

A luxury watch boutique site with a WhatsApp order flow and a free Supabase backend. Customers browse the collection, choose a watch, and send a fully pre-filled order to WhatsApp. The owner manages the live catalogue, delivery settings and orders from a hidden admin panel.

## Live site

- Website: <https://auvyron-watch-shop.vercel.app>
- Admin: <https://auvyron-watch-shop.vercel.app/?admin=1>
- Source: <https://github.com/Jasim-sami/auvyron-watch-shop> (private)
- Hosting: Vercel project `auvyron-watch-shop`, connected to the `main` branch of the GitHub repository. Pushing to `main` redeploys automatically.

Catalogue, orders and settings live in Supabase, so adding or editing a watch in Admin does **not** need a GitHub push or a Vercel redeploy.

## Run locally

Option A — double-click `start.bat`.

Option B — Python:

```
cd "C:\Users\Laptop House\Downloads\aiii\watch_shop"
python -m http.server 8080
```

Then open <http://localhost:8080>.

## Backend (Supabase)

The live catalogue and orders use the free Supabase project **auvyron-store**:

- Project URL: `https://uoufyogckhabztivqbqu.supabase.co`
- Tables: `products`, `orders`, `settings`
- Storage bucket: `product-images` (public photos)
- The browser uses the **publishable key** only. The `service_role` / secret key must never be placed in this repository or the website.
- Row Level Security is enabled:
  - Anyone can read products and settings.
  - Anyone can create an order (needed for guest checkout).
  - Only the signed-in owner can add, edit or delete products, read orders, update order status, or publish settings.
  - Only the signed-in owner can upload product photos.
- Public sign-ups are disabled in Supabase, so the owner account is the only account.

### Owner login

- Admin email: `admin@auvyron.store`
- The initial password was provided separately at setup. Change it in **Admin → Security** after your first login.
- Passwords are managed by Supabase Authentication, not stored in the website. Changing the password in the admin panel updates it for every device.
- The owner session stays signed in on the owner's browser until **Lock** is pressed.

## Add a new watch (live immediately)

1. Open the owner panel:
   - Press **Ctrl + Alt + A**, or
   - Add **`?admin=1`** (or **`#admin`**) to the address, or
   - **Triple-click / triple-tap the AUVYRON logo** in the header.
2. Enter the owner password.
3. In **Products**, upload one or more photos.
4. Enter the product name and price (for example `AED 45,000`).
5. Optional: set a **discount %** and a **delivery charge** (for example `AED 50`).
6. Add a description, brand, colour name, SKU and details if you want.
7. Click **Save Product**.

The watch is saved to Supabase and appears on the live site when a customer opens or refreshes it. No GitHub commit or Vercel redeploy is needed.

**Download backup** in Admin → Products downloads a `catalog.js` snapshot. It is optional; the live catalogue is in Supabase.

### Product photos

Photos are compressed in the browser and uploaded to the Supabase `product-images` bucket. They are publicly readable so customers can see them. If an upload fails (for example, no connection), the site keeps a local copy so the product is not lost; use a stable connection when publishing.

### Discounts

Enter a percentage such as `10`. The site automatically shows the sale price (for example AED 45,000 → AED 40,500), strikes through the original price, shows a `-10%` badge and uses the discounted price in the cart, checkout and WhatsApp order. A product discount applies to all of its colour variants. Leave the field empty for no discount.

### Delivery charges

Enter a delivery charge such as `AED 50`. It is added once per cart line (not per quantity). If any item has a delivery charge, the site uses the sum of those item charges. Country delivery settings are only used when no item has a delivery charge; otherwise delivery is shown as “to be confirmed on WhatsApp”.

## WhatsApp orders

- Orders go to **+971 56 955 3910** (`971569553910`).
- Change it in **Admin → Products → WhatsApp number**; the change is published to Supabase and used by customers on their next page load.
- A customer clicks a watch → **Order via WhatsApp** → enters name, phone number and an optional WhatsApp number (if different) → **Send Order via WhatsApp**.
- Cart checkout asks for the same phone and WhatsApp details. Pressing **Place Order** saves the order to Supabase and opens WhatsApp immediately with the complete pre-filled message.
- The site uses the official click-to-chat link: `https://wa.me/971569553910?text=...`. The full message is URL-encoded; there is no site-made WhatsApp API step or intermediate page.
- On desktop the link opens in a new tab and WhatsApp hands off to WhatsApp Desktop/Web; on Android and iPhone it opens the WhatsApp app directly. If the automatic open is blocked, the order-success screen has a **Confirm Order via WhatsApp** button to reopen it.
- WhatsApp opens with the message pre-filled. The customer must press **Send** in WhatsApp — nothing is sent automatically.
- Order numbers come from a shared Supabase sequence, so they do not collide between customers or devices.

The WhatsApp message includes:

- Order number, date and time
- Customer name, phone number, WhatsApp number, country, city, address and notes
- A request to **pin the customer's location in the WhatsApp chat** for accurate delivery
- Product name, product ID, colour/variant, SKU, quantity
- Original price, discount percentage (if any), unit price, subtotal, delivery and total
- The page URL

## Admin

Access is hidden: **Ctrl + Alt + A**, `?admin=1`, `#admin`, or triple-click/tap the logo.

- **Products** — add, edit and delete watches; set the WhatsApp number, discount % and delivery charge.
- **Delivery** — optional per-country defaults (UAE, Saudi Arabia, Qatar, Oman). Used only when cart items have no delivery charge. If a country is not configured, checkout shows delivery as "to be confirmed on WhatsApp".
- **Orders** — live orders from Supabase. Search and update order, payment and WhatsApp status.
- **Security** — change the owner password (minimum 6 characters). The current password is verified by Supabase before the change.
- **Lock** — signs out of the admin session on this browser.

## Important limits

- Supabase's free plan includes 500 MB database, 1 GB file storage and pauses inactive projects. For a very large catalogue with many high-resolution photos, watch the usage dashboard.
- Product photos are uploaded to Supabase Storage. Deleting a product does not automatically delete its old photo file; empty unused files from the Supabase Storage dashboard if needed.
- Guest checkout allows anyone to create an order (there is no customer account). This is required for WhatsApp ordering. Spam orders can be deleted from Admin → Orders.
- Orders are visible only to the signed-in owner. Customers never see the orders list.
- If Supabase is temporarily unavailable, the site falls back to the last locally cached catalogue and the WhatsApp order still opens; the order may not reach the online Orders list.
- Shipping/delivery prices, delivery times, courier names and business details were not invented. Add only verified information.
- Keep the Supabase **secret/service_role key** out of this repository and out of the browser. Only the publishable key belongs in `index.html`.

## Deploy free (Vercel + GitHub)

The site is static and deploys with no build step. See **[DEPLOY.md](DEPLOY.md)** for the exact GitHub upload and Vercel import settings.

The Supabase backend is already configured, so the deployed site works immediately.

## Branding

- Brand: AUVYRON — "Where Every Second Defines Elegance."
- Palette: Deep Black `#0B0B0B`, Charcoal `#171717`, Champagne Gold `#C6A56B`, Warm Ivory `#F5F1E8`, Soft White `#FFFFFF`, Muted Grey `#8C8C8C`.
- Official logo: `assets/logo.png`. Favicon: `assets/favicon.png`.
- Header brand: cropped emblem and wordmark from the official logo (`assets/emblem.png`, `assets/wordmark.png`) for a larger, bolder lockup.
- Demo imagery is original AUVYRON artwork (`assets/hero-watch.svg`, `assets/editorial-watch.svg`, `assets/watch-silver.svg`, `assets/watch-black.svg`, `assets/watch-gold.svg`) with no third-party brand names or logos. Replace it with your own photos from Admin.
