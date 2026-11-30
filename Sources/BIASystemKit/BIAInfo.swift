//
//  Created by Stefan Nebel on 30.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

#if os(watchOS)
    import WatchKit
#else
    import UIKit
#endif

public enum BIAInfo {
    /// Information about the processor, like the number of cores.
    public static let processor = ProcessorHelper.self

    /// Information about the safety of the device, like whether it is jailbroken.
    public static let secure = SecureHelper.self

    #if os(watchOS)
        /// The model and the system version of the device.
        @MainActor
        public static func device(for device: WKInterfaceDevice) -> DeviceHelper {
            DeviceHelper(version: device.systemVersion)
        }
    #else
        /// The model and the system version of the device.
        @MainActor
        public static func device(for device: UIDevice) -> DeviceHelper {
            DeviceHelper(version: device.systemVersion)
        }
    #endif
}
