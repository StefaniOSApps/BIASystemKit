# Contributing

## Development checks

[Mint](https://github.com/yonaskolb/Mint) installs SwiftLint and SwiftFormat in the versions of the `Mintfile`.

```bash
make install
make test
make lint
make format
```

`make test` uses the iOS simulator. Another platform takes a destination:

```bash
make test DESTINATION='platform=visionOS Simulator,name=Apple Vision Pro'
```

## Adding devices

`make devices` lists the identifiers that the selected Xcode knows and the package does not. CI runs it too.

- Names come from the device database of Xcode (`device_traits.db` of each platform).
- Apple Watch names with the case size, and devices that Xcode no longer lists or does not tell apart, come from [AppleDB](https://appledb.dev).

Last checked on 30 November 2026 with Xcode 27.2 and AppleDB.

## Jailbreak traces

A trace needs a source, must not exist on an untouched device and must not need an [API that requires a reason](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api), so no `stat`, `lstat` or `statfs`.

| Trace | Source |
| ----- | ------ |
| Cydia, MobileSubstrate, apt | [OWASP MASTG](https://mas.owasp.org/MASTG/knowledge/ios/MASVS-RESILIENCE/MASTG-KNOW-0084/) |
| Sileo, Zebra | [IOSSecuritySuite](https://github.com/securing/IOSSecuritySuite/blob/master/IOSSecuritySuite/JailbreakChecker.swift) |
| `/var/jb` | [Theos](https://theos.dev/docs/rootless) |
| `systemhook.dylib`, `procursus` | [Dopamine](https://github.com/opa334/Dopamine) |
| TweakInject | [ElleKit](https://github.com/tealbathingsuit/ellekit) |
| `.jbroot-` | [RootHide](https://github.com/roothide/Bootstrap) |

## Release process

SwiftPM takes a version as soon as its tag exists, so the tag comes last:

1. Merge everything into `main`. For a new major version, update the version in the README first.
2. Start the [Release workflow](https://github.com/StefaniOSApps/BIASystemKit/actions/workflows/release.yml) on `main` with the version, or run
   ```bash
   gh workflow run release.yml --ref main -f version=3.0.0
   ```
3. The workflow checks that the version is valid and newer than the last one, runs CI, checks the version again and creates the tag and the GitHub release with automatically generated notes. The second check matters for a re-run: meanwhile a newer version may be out.

Versions follow [Semantic Versioning](https://semver.org) without a leading `v`. New devices are a minor version, changes to the public API that break callers a major one.
