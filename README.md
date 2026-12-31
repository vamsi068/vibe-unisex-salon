# VIBE — Unisex Family Saloon

Flutter responsive web & multi-platform application for **VIBE Unisex Family Saloon** powered dynamically by Supabase Data API (`https://uqsiiyswydlqckoyzcik.supabase.co/rest/v1/`).

## Supabase Setup
1. Open your Supabase Dashboard → **SQL Editor**.
2. Run [`supabase/schema.sql`](supabase/schema.sql) (or [`supabase/update_location.sql`](supabase/update_location.sql) to update location/contact details on an existing setup).

## Local Development
```bash
flutter pub get
flutter run -d chrome
```

## Deploy to GitHub Pages
This repository includes an automatic GitHub Actions workflow at [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml) that analyzes, tests, builds Flutter Web with the automatic repository `--base-href`, and deploys to GitHub Pages on every push to `main`.

1. Create a new repository on GitHub (e.g. `vibe_unisex_salon`).
2. Push your code from the project folder:
   ```powershell
   git init -b main
   git add .
   git commit -m "Deploy VIBE Unisex Family Saloon"
   git remote add origin https://github.com/<YOUR_USERNAME>/<YOUR_REPO>.git
   git push -u origin main
   ```
3. On GitHub, go to **Settings → Pages → Build and deployment → Source** and select **GitHub Actions**.
4. Open the **Actions** tab (or click **Run workflow** once) — your live site will be published at:
   `https://<YOUR_USERNAME>.github.io/<YOUR_REPO>/`
