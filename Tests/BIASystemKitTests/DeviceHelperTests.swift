//
//  Created by Stefan Nebel on 14.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Foundation
import Testing

#if os(watchOS)
    import WatchKit
#else
    import UIKit
#endif

struct DeviceHelperTests {
    @Test(arguments: [
        ("iPhone12,5", "iPhone 11 Pro Max"),
        ("iPhone19,4", "iPhone Duo"),
        ("iPad7,5", "iPad (6th generation)"),
        ("iPad19,1", "iPad mini (A20 Pro)"),
        ("iPod5,1", "iPod touch (5th generation)"),
        ("Watch3,4", "Apple Watch Series 3 (GPS, 42mm)"),
        ("Watch8,5", "Apple Watch Series 12 (GPS + Cellular, 46mm)"),
        ("AppleTV18,1", "Apple TV 4K (4th generation)"),
        ("RealityDevice17,1", "Apple Vision Pro (M5)")
    ])
    func `a known model has a formatted name`(modelName: String, formattedName: String) {
        // Act
        let device = DeviceHelper(version: "26.0", modelName: modelName)

        // Assert
        #expect(device.modelName == modelName)
        #expect(device.formattedName == formattedName)
        #expect(device.formattedNameIfPossible == formattedName)
    }

    @Test
    func `an unknown model falls back to its identifier`() {
        // Act
        let device = DeviceHelper(version: "26.0", modelName: "iPhone0,0")

        // Assert
        #expect(device.formattedName == nil)
        #expect(device.formattedNameIfPossible == "iPhone0,0")
    }

    @Test
    func `the version is the system version`() {
        // Act
        let device = DeviceHelper(version: "26.5")

        // Assert
        #expect(device.version == "26.5")
    }

    @Test
    func `the machine is the one the kernel reports`() throws {
        // Arrange
        var size = 0
        try #require(sysctlbyname("hw.machine", nil, &size, nil, 0) == 0)
        var bytes = [UInt8](repeating: 0, count: size)
        try #require(sysctlbyname("hw.machine", &bytes, &size, nil, 0) == 0)
        let reported = String(bytes: bytes.prefix { $0 != 0 }, encoding: .utf8)

        // Act
        let machine = DeviceHelper.machine

        // Assert
        #expect(machine == reported)
    }

    @Test
    @MainActor
    func `the current device is the one the app runs on`() throws {
        // Arrange
        #if targetEnvironment(simulator)
            let modelName = try #require(ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"])
        #else
            let modelName = DeviceHelper.machine
        #endif

        // Act
        #if os(watchOS)
            let device = BIAInfo.device(for: .current())
            let version = WKInterfaceDevice.current().systemVersion
        #else
            let device = BIAInfo.device(for: .current)
            let version = UIDevice.current.systemVersion
        #endif

        // Assert
        #expect(device.modelName == modelName)
        #expect(device.formattedName == DeviceNames.all[modelName])
        #expect(device.version == version)
    }
}
