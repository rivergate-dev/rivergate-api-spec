#!/usr/bin/env sh
set -eu

core_dir=${1:-../rivergate}
core_dir=$(cd "$core_dir" && pwd)
test -f "$core_dir/api/openapi.yaml" || { echo "core OpenAPI embed not found: $core_dir/api/openapi.yaml" >&2; exit 1; }
cmp -s openapi.yaml "$core_dir/api/openapi.yaml" || {
  echo "API contract differs from the server's embedded copy; update the core repository in the same change." >&2
  exit 1
}
