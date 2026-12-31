# Railway hosting

## First GitHub upload

1. Create an empty repository on GitHub.
2. Open Command Prompt in this project folder and run the commands shown by `update_github.bat` on its first run, replacing `YOUR_GITHUB_REPOSITORY_URL` with your repository URL. Sign in to GitHub when Git prompts you.
3. In Railway, create a project from that GitHub repository. Railway detects `railway.json` and starts the web server on its assigned port.
4. In Railway service settings, add a Volume mounted at `/data`. Set `CRAFTLAND_DATA_DIR=/data` in Variables. This keeps uploaded accounts and counters across redeploys.
5. Set `CRAFTLAND_USER` and `CRAFTLAND_PASS` in Railway Variables to private, strong values. The server will not start on Railway until `CRAFTLAND_PASS` is set.
6. Generate a public Railway domain in the service's Networking settings.

Uploads are written to `CRAFTLAND_DATA_DIR/accounts.json`. The app now keeps uploaded accounts by default instead of automatically deleting accounts rejected by the external JWT check. For data to survive Railway redeploys, the `/data` Volume and `CRAFTLAND_DATA_DIR=/data` setting above are required.

After setup, run `update_github.bat` to commit and push changes. Railway deploys pushes automatically when its GitHub service is connected.

The `.gitignore` excludes `accounts.json`, `proxies.txt`, and runtime data so credentials and account lists are not uploaded. Upload account data through the app after the `/data` volume is mounted.

## Local Windows run

Run `run_ui.bat`, or use:

```bat
cd /d "C:\Users\Admin\Downloads\MIDX_EMPIRE_PROXY_BOT\CHINNU_CRATLAND_ALL2\CHINNU_CRATLAND_ALL2"
python ui_server.py --host 127.0.0.1 --port 8765
```

`requirements.txt` has no pinned versions, so Railway installs the listed packages during build.
