# Deploy AUVYRON free on Vercel + GitHub

The site is static and needs **no build step, no server and no environment variables**. The catalogue, orders and admin login are handled by the already-configured Supabase project.

## Current deployment

- Live URL: <https://auvyron-watch-shop.vercel.app>
- Admin URL: <https://auvyron-watch-shop.vercel.app/?admin=1>
- GitHub repository: <https://github.com/Jasim-sami/auvyron-watch-shop> (private)
- Vercel project: `jasimsami009-2288/auvyron-watch-shop` (Hobby plan), connected to the `main` branch of the GitHub repository.
- Vercel settings: Framework Preset **Other**, Root Directory empty, Build Command empty, Output Directory empty.
- Every push to `main` triggers a new production deployment. Catalogue changes made in Admin are saved straight to Supabase and do not require a push.

The steps below are the recovery/manual setup reference.

## What gets uploaded

Put these at the **root** of the GitHub repository:

- `index.html`
- `catalog.js` (first-paint fallback; the live catalogue comes from Supabase)
- `assets/` (all images **and** `assets/vendor/supabase.js`)
- `vercel.json`
- `.gitignore`
- `README.md` / `DEPLOY.md` (optional)

Do **not** upload the parent `aiii` folder or the `_auvyron_deployment` folder (it contains local setup files and private credentials). `index.html` must be at the repository root. If the repository contains a `watch_shop` folder instead, set Vercel's **Root Directory** to `watch_shop`.

## 1. Put the site on GitHub

Create a repository, for example `auvyron-watch-shop`. **Private is recommended** because the deployment notes include business setup details.

### GitHub website

1. GitHub → **New repository** → create it empty (no README/gitignore).
2. On the empty repo page, choose **uploading an existing file**.
3. Upload `index.html`, `catalog.js`, `vercel.json`, `.gitignore`, `README.md`, `DEPLOY.md` and the whole `assets` folder.
4. Commit.

### Or with Git

From this folder:

```bash
git init
git add .
git commit -m "AUVYRON website"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/auvyron-watch-shop.git
git push -u origin main
```

## 2. Deploy on Vercel

1. Sign in to [vercel.com](https://vercel.com) **with GitHub**.
2. **Add New → Project**.
3. Import the `auvyron-watch-shop` repository.
4. Settings:
   - **Framework Preset:** Other
   - **Root Directory:** `./`
   - **Build Command:** leave empty
   - **Output Directory:** leave empty
5. Click **Deploy**.

The production URL is `https://auvyron-watch-shop.vercel.app`. Every future push to `main` redeploys automatically. The current Vercel project is already connected to this repository, so a manual import is only needed if the project is ever deleted.

## 3. After deploying — test checklist

- Home page and watch images load.
- Product detail, colour choice, cart and checkout open.
- Add a watch in Admin and refresh the live site in a private window; the watch appears.
- Clicking a WhatsApp order button opens `wa.me/971569553910` with the pre-filled message.
- Place a test order and confirm it arrives in WhatsApp (press Send manually).
- The test order appears in **Admin → Orders** after refreshing.
- Admin access: `?admin=1`. Sign in with the owner email and the password provided separately. Change it in **Admin → Security**.
- Open the live URL on a phone and a desktop browser.

## 4. Add or edit a watch

The live catalogue is stored in Supabase, so publishing is immediate:

1. Open your live site and enter Admin.
2. Add or edit the watch, upload photos, then click **Save Product**.
3. Refresh the live site. The new watch is now visible to customers.

No GitHub commit or Vercel redeploy is needed for catalogue changes.

## 5. Supabase notes

Project: `auvyron-store`

- Tables: `products`, `orders`, `settings`
- Storage bucket: `product-images`
- Owner email: `admin@auvyron.store`
- Public sign-ups are disabled; only the owner account exists.
- The browser uses only the **publishable** key. **Never** put the `service_role` / secret key in `index.html`, GitHub or Vercel. It bypasses all security rules.
- If you need to reset the owner password and cannot sign in, use Supabase Dashboard → Authentication → Users → the owner user → reset password.
- The free plan pauses inactive projects. Check the Supabase dashboard occasionally; restore the project if it is paused.

## Troubleshooting

- **Admin says “Wrong password”** — use the email `admin@auvyron.store` (the form only asks for the password) and the latest password. If it was changed and forgotten, reset it in Supabase Dashboard → Authentication → Users.
- **New watch does not appear** — check that you clicked **Save Product**, that you are signed in as the owner, and that the browser is online. Then refresh the customer page.
- **Photos fail to upload** — check the Supabase project is active and the `product-images` bucket exists. The site keeps a local copy as a fallback, but the live customer needs the uploaded public URL.
- **WhatsApp does not open** — allow pop-ups for the site; the order-success screen has a **Confirm Order via WhatsApp** button.

## Note on Vercel’s free plan

Vercel’s Hobby plan is intended for non-commercial use. Check Vercel’s current terms for a commercial shop; a paid plan may be required later.
