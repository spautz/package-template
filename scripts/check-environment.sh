#!/usr/bin/env bash

# This checks versions of Node, pnpm, and any other tools required

###################################################################################################
# Standard setup for all scripts

THIS_SCRIPT_NAME=$(basename "$0")
echo "### Begin ${THIS_SCRIPT_NAME}"

# Fail if anything in here fails
set -euo pipefail

# Always run from the repo root
REPO_ROOT=$(git -C "$(dirname "${BASH_SOURCE[0]:-$0}")" rev-parse --show-toplevel)
pushd "$REPO_ROOT"

# shellcheck source=scripts/helpers/helpers.sh
source ./scripts/helpers/helpers.sh

###################################################################################################
# Main body

if ! command_exists pnpm; then
  echo "Could not find pnpm!"
  exit 1
fi

save_lockfile_state
run_command pnpm doctor
run_command pnpm dlx check-node-version --package --print
restore_lockfile_state

###################################################################################################
# Standard teardown for all scripts

popd
echo "### End ${THIS_SCRIPT_NAME}"
