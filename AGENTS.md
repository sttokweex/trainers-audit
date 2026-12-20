# Cloud development launch

- Use Node.js 22+ and pnpm 9.15.9 for this checkout.
- To install dependencies and start the cloud preview, run `bash scripts/cloud-dev.sh` from the repository. It installs with a writable pnpm store under `/tmp` and starts Vite on port 5173 with `--strictPort`.
- Keep the cloud preview on port 5173. Do not switch to 3000 when the configured preview portal is 5173.
- If `CODEX_PREVIEW_HOST` is available from the current environment's HTTP portal, pass its exact hostname in that variable when starting the script so Vite accepts the preview host.
- Use only the exact HTTP preview URL returned by the current environment status; never construct or reuse a preview hostname from another chat.
- If the hosted preview returns `403 Access denied`, open port 5173 with `codex_app__open_cloud_preview` and give the user the returned `localUrl` instead of the hosted URL.
- When starting a project, provide a preview link only after verifying that it opens in the user's browser. A successful response from an internal server address alone does not verify the user-facing link.
- For every user-requested code or documentation change, commit it directly to `main` and push it to `origin/main`.
- After each push, check the GitHub Pages workflow and deployment status. Report publication as successful only after the workflow completes successfully; report any failure or pending status accurately.
