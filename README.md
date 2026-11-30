<p align="center">
	<b>
	BIASystemKit is a Framework for iOS to getting simply the device name!
	</b>
</p>

## Installation

Add the package in Xcode under *File › Add Package Dependencies…* with the URL

```
https://github.com/StefaniOSApps/BIASystemKit
```

or in a `Package.swift`:

```swift
.package(url: "https://github.com/StefaniOSApps/BIASystemKit", from: "2.1.0")
```

## Example
```swift
print(BIAInfo.device(for: .current).modelName)
// String: x86_64

print(BIAInfo.device(for: .current).formattedName)
// String?: iPhone 11 Pro Max

print(BIAInfo.device(for: .current).version)
// String: 13.0.1

print(BIAInfo.system.upTime(unitsStyle: .short))
// String?: 2 days, 18 hr, 14 min, 3 sec

print(BIAInfo.system.upTime)
// TimeInterval: 238443.2

print(BIAInfo.secure.isJailBroken)
// Bool: false

print(BIAInfo.processor.count)
// Int: 6

print(BIAInfo.processor.activeCount)
// Int: 4
```
