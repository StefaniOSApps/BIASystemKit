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
