# Cloudflare Tunnel setup

This project needs a regular Python host (VPS or Railway). The bot opens outbound TCP/UDP sockets and runs background tasks, so Cloudflare Workers and Pages cannot host the Python bot itself. Cloudflare Tunnel can securely publish the web UI from that host without opening an inbound server port.

## Configure the app host

1. Deploy this repository to a Linux VPS or Railway. Keep the existing Python start command: `python ui_server.py --host 127.0.0.1 --port 8765 --no-browser`.
2. Set `CRAFTLAND_PUBLIC=1`, `CRAFTLAND_USER`, and a long unique `CRAFTLAND_PASS` in the host's private environment variables. The app refuses to start in public mode if `CRAFTLAND_PASS` is missing.
3. Set `CRAFTLAND_DATA_DIR` to persistent storage on the host (for example `/data` on a VPS volume). Without persistent storage, local JSON account data may be lost when the service is rebuilt.
4. Confirm the app responds on `http://127.0.0.1:8765` from the host.

## Publish it with Cloudflare

1. In the Cloudflare Zero Trust dashboard, create a named Tunnel and add a **Public Hostname** for a domain in your Cloudflare account. Set the service to `http://127.0.0.1:8765` on the machine that runs the app.
2. Install `cloudflared` on that same machine and run the tunnel using its token. Store the token only as a host secret (for example `CLOUDFLARE_TUNNEL_TOKEN`); do not put it in Git or a checked-in config file.
3. In Zero Trust Access, add an Access application and allow only the intended users before sharing the hostname. The app also has its own username/password login.
4. Keep the origin bound to `127.0.0.1`; do not expose port 8765 directly to the public internet.

For Railway, run `cloudflared` as a separate always-on tunnel connector on a small VPS that can reach the Railway app's private/public origin, or use a supported tunnel sidecar setup. Do not run the tunnel token command in a GitHub Actions workflow.

## Use Firebase Firestore for account storage

1. In Firebase Console, create a Firebase project (or choose an existing one), then create a **Cloud Firestore** database in production mode.
2. In Project settings > Service accounts, generate a private key JSON. Add the complete JSON as the host secret `FIREBASE_SERVICE_ACCOUNT_JSON`. Never add this key file to the repository or browser code.
3. Set `FIREBASE_ACCOUNTS_COLLECTION=craftland_accounts` (or another collection name). Remove `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` if switching from Supabase; configure only one database backend.
4. Redeploy. The app reads existing Firestore documents at startup and writes uploaded accounts to documents named by UID. Upload your existing account list once to migrate it from the old JSON file or Supabase.

Firestore security rules should deny direct client access; this app accesses it with the server service account. The Firebase project/database itself must be created in your Firebase account, since this repository cannot create resources in an account without its credentials.

## GitHub repository

You can keep this in the existing repository. A separate repository is optional and useful only if you want a different access/team boundary or independent project history. `accounts.json`, `proxies.txt`, and runtime files are ignored by `.gitignore`; keep real credentials, account dumps, proxy lists, Supabase keys, and tunnel tokens out of commits. The app source and this setup guide are safe to keep in a private or public repo once you have checked that no secrets were committed earlier.
