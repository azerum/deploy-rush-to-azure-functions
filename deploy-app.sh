#!/bin/bash

rush build --to @local/app &&
cd common/temp &&
rm -rf app-deployed deployed.zip &&
rush-pnpm deploy --filter=@local/app --node-linker=hoisted --prod app-deployed &&
cd app-deployed &&
zip -r ../app-deployed.zip .
