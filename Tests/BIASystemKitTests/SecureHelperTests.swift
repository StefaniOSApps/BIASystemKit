//
//  Created by Stefan Nebel on 30.11.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Testing

struct SecureHelperTests {
    @Test(arguments: ["/Applications/Cydia.app", "/private/var/lib/apt/"])
    func `a trace of a jailbreak is found`(trace: String) {
        // Act
        let isJailBroken = SecureHelper.isJailBroken { $0 == trace }

        // Assert
        #expect(isJailBroken)
    }

    @Test
    func `a device without a trace is not jailbroken`() {
        // Act
        let isJailBroken = SecureHelper.isJailBroken { _ in false }

        // Assert
        #expect(!isJailBroken)
    }

    #if targetEnvironment(simulator)
        @Test
        func `the simulator is not jailbroken`() {
            // Act
            let isJailBroken = BIAInfo.secure.isJailBroken

            // Assert
            #expect(!isJailBroken)
        }
    #endif
}
