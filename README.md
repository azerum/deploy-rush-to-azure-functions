Proof-of-concept: deploy Rush.js project to Azure Functions App

Versions:

- Node.js 22
- Rush.js 5.157.0
- PNPM 9.15.9

Steps:

1. Use Node.js 22, e.g. via `nvm use`
2. `rush install`
3. `./deploy-app.sh`. This creates `common/temp/app-deployed` directory that
can be zipped and deployed to Azure
4. `common/temp/app-deployed.zip` is created automatically too

How:

Uses `rush-pnpm deploy --filter=<project-name> --prod --node-linker=hoisted <output>`

- `rush-pnpm deploy --filter=...` creates self-contained directory for `<project-name>`
- `--prod` ensures only production deps are included in `node_modules`
- `--node-linker=hoisted` ensures `node_modules` has no symlinks

The command is ran from `common/temp`, where Rush.js keeps `pnpm-workspace.yaml`
