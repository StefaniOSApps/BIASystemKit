//
//  Created by Stefan Nebel on 30.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

import Foundation

public enum SecureHelper {
    /// Whether the device is jailbroken.
    public static let isJailBroken = isJailBroken(fileExists: FileManager.default.fileExists(atPath:))

    static func isJailBroken(fileExists: (String) -> Bool) -> Bool {
        [
            "/Applications/Cydia.app",
            "/private/var/lib/apt/"
        ].contains(where: fileExists)
    }
}
