#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

platforms="$(xcode-select -p)/Platforms"

listed=$(grep -hoE '"[A-Za-z]+[0-9]+,[0-9]+"' Sources/BIASystemKit/Device/DeviceNames+*.swift | tr -d '"' | sort -u)

products=""

for platform in iPhoneOS WatchOS AppleTVOS XROS; do
  found=$(sqlite3 -readonly "$platforms/$platform.platform/usr/standalone/device_traits.db" 'SELECT DISTINCT ProductType FROM Devices')

  if [[ -z "$found" ]]; then
    echo "Xcode lists no devices for $platform."
    exit 1
  fi

  products+="$found"$'\n'
done

known=$(echo "$products" | sed -E 's/-[A-Z]$//' | grep -E '^(iPhone|iPad|iPod|Watch|AppleTV|RealityDevice)[0-9]+,[0-9]+$' | sort -u)

missing=$(comm -13 <(echo "$listed") <(echo "$known"))

if [[ -n "$missing" ]]; then
  echo "Devices Xcode knows that are missing in Sources/BIASystemKit/Device:"
  echo "$missing"
  exit 1
fi

echo "All $(echo "$known" | wc -l | tr -d ' ') devices Xcode knows are listed."
