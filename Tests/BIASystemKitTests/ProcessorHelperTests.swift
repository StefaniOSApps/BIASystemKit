//
//  Created by Stefan Nebel on 30.11.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

import BIASystemKit
import Testing

struct ProcessorHelperTests {
    @Test
    func `the active cores are some of all cores`() {
        // Act
        let active = BIAInfo.processor.activeCount

        // Assert
        #expect(active > 0)
        #expect(active <= BIAInfo.processor.count)
    }
}
