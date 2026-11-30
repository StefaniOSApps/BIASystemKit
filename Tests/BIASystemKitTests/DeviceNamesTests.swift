//
//  Created by Stefan Nebel on 30.11.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Testing

struct DeviceNamesTests {
    @Test(arguments: [
        ("iPhone", DeviceNames.iPhone),
        ("iPad", DeviceNames.iPad),
        ("iPod", DeviceNames.iPodTouch),
        ("Watch", DeviceNames.appleWatch),
        ("AppleTV", DeviceNames.appleTV),
        ("RealityDevice", DeviceNames.appleVision)
    ])
    func `a family only lists its own identifiers`(prefix: String, names: [String: String]) {
        // Act
        let foreign = names.keys.filter { identifier in
            let numbers = identifier.dropFirst(prefix.count).split(separator: ",", omittingEmptySubsequences: false)
            return !identifier.hasPrefix(prefix) || numbers.count != 2 || numbers.contains { Int($0) == nil }
        }

        // Assert
        #expect(!names.isEmpty)
        #expect(foreign.isEmpty)
    }

    @Test
    func `all families are listed`() {
        // Arrange
        let families = [
            DeviceNames.iPhone,
            DeviceNames.iPad,
            DeviceNames.iPodTouch,
            DeviceNames.appleWatch,
            DeviceNames.appleTV,
            DeviceNames.appleVision
        ]

        // Act
        let count = families.map(\.count).reduce(0, +)

        // Assert
        #expect(DeviceNames.all.count == count)
    }
}
