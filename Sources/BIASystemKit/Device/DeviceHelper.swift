//
//  Created by Stefan Nebel on 14.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

import Foundation

public struct DeviceHelper: Sendable {
    /// Current version of the operating system.
    public let version: String

    /// Model identifier like 'iPhone18,1'. In the simulator, the identifier of the simulated device.
    public let modelName: String

    /// Formatted name like 'iPhone 17 Pro', if the model is known.
    public let formattedName: String?

    /// Formatted name like 'iPhone 17 Pro' if the model is known, otherwise the model identifier.
    public var formattedNameIfPossible: String {
        formattedName ?? modelName
    }

    init(version: String, modelName: String = Self.currentModelName) {
        self.version = version
        self.modelName = modelName
        formattedName = DeviceNames.name(for: modelName)
    }
}

extension DeviceHelper {
    static var machine: String {
        var system = utsname()
        uname(&system)
        return withUnsafeBytes(of: system.machine) { bytes in
            String(bytes: bytes.prefix { $0 != 0 }, encoding: .utf8) ?? "unknown"
        }
    }

    private static var currentModelName: String {
        #if targetEnvironment(simulator)
            ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? machine
        #else
            machine
        #endif
    }
}
