#!/usr/bin/env bash
set -euo pipefail

owner=${1:-}
if [[ ! "$owner" =~ ^[A-Za-z0-9]([A-Za-z0-9-]{0,37}[A-Za-z0-9])?$ ]]; then
  echo "Usage: $0 <github-user-or-organization>" >&2
  exit 2
fi

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
for file in "$root/config.yaml" "$root/beta/config.yaml" "$root/edge/config.yaml"; do
  sed -i -E \
    -e "s#^url: https://github.com/[^/]+/addon-ha-hearth\$#url: https://github.com/$owner/addon-ha-hearth#" \
    -e "s#^image: ghcr.io/[^/]+/addon-ha-hearth-[{]arch[}]\$#image: ghcr.io/$owner/addon-ha-hearth-{arch}#" \
    "$file"
done

sed -i -E \
  -e "s#^url: https://github.com/[^/]+/addon-ha-hearth\$#url: https://github.com/$owner/addon-ha-hearth#" \
  -e "s#^maintainer:.*\$#maintainer: $owner#" \
  "$root/repository.yaml"

sed -i \
  -e "s#knowald/addon-ha-hearth#$owner/addon-ha-hearth#g" \
  -e "s#knowald/ha-hearth#$owner/ha-hearth#g" \
  "$root/README.md"

echo "Configured add-on metadata for https://github.com/$owner/addon-ha-hearth"
echo "Set the repository Actions variable HEARTH_REPOSITORY=$owner/ha-hearth before publishing."
