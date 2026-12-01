# BIASystemKit

Names the device an app runs on, for example `iPhone 17 Pro` instead of `iPhone18,1`.

## Requirements

| BIASystemKit | Xcode | Platforms                               |
| ------------ | ----- | --------------------------------------- |
| 3.x          | 27.0+ | iOS 15, tvOS 15, watchOS 9, visionOS 1  |
| 2.x          | 12.0+ | iOS 9                                   |

## Installation

Add the package in Xcode under *File › Add Package Dependencies…* with the URL

```
https://github.com/StefaniOSApps/BIASystemKit
```

or in a `Package.swift`:

```swift
.package(url: "https://github.com/StefaniOSApps/BIASystemKit", from: "3.0.0")
```

CocoaPods and Carthage are supported up to 2.1.

## Usage

```swift
import BIASystemKit

let device = BIAInfo.device(for: .current) // watchOS: .current()

device.modelName
// String: iPhone18,1

device.formattedName
// String?: iPhone 17 Pro

device.formattedNameIfPossible
// String: iPhone 17 Pro, or the model identifier of a device that is not listed yet

device.version
// String: 26.5

BIAInfo.processor.count
// Int: 6

BIAInfo.processor.activeCount
// Int: 4

BIAInfo.secure.isJailBroken
// Bool: false
```

`device(for:)` belongs to the main actor. In the simulator it describes the simulated device.

`isJailBroken` looks for the files and the loaded libraries of known jailbreaks. It is a hint, since a jailbreak can hide itself, and always `false` in the simulator and on a Mac.

## Privacy

The package collects no data and uses none of the [APIs that require a reason](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api), so it has no privacy manifest.

## Upgrading from 2.x

- `BIAInfo.system` is gone. Apple requires a declared reason to read the system uptime, and none covers a package that only passes it on. Use `ProcessInfo.processInfo.systemUptime` and declare the reason in the app.
- The names follow Apple's spelling, without the connectivity for iPhone and iPad: `iPad (6th generation)` instead of `iPad (6th Gen) (Wifi)`.
- The simulator returns the simulated device instead of `x86_64` and `64-bit Simulator`.
- `DeviceHelper` is a struct, and `BIAInfo.processor` and `BIAInfo.secure` are constants.

## License

MIT, see [LICENSE](LICENSE). It is not required, but we are happy to hear from you if you use BIASystemKit.
