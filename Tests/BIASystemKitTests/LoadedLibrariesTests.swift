//
//  Created by Stefan Nebel on 01.12.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Foundation
import Testing

struct LoadedLibrariesTests {
    /// Whether a library is listed before and after it is loaded. A process observes that once, also if tests repeat.
    private static let observation: (before: Bool, after: Bool)? = {
        let library = "/usr/lib/libexslt.0.dylib"
        let before = isListed(library)
        guard let handle = dlopen(library, RTLD_NOW) else { return nil }

        defer { dlclose(handle) }
        return (before, isListed(library))
    }()

    private static func isListed(_ library: String) -> Bool {
        LoadedLibraries.paths.contains { $0.hasSuffix(library) }
    }

    @Test
    func `a library that is already loaded is listed`() {
        // Act
        let isListed = Self.isListed("/Foundation")

        // Assert
        #expect(isListed)
    }

    @Test
    func `a library that is loaded later is listed`() throws {
        // Act
        let observation = try #require(Self.observation)

        // Assert
        #expect(!observation.before)
        #expect(observation.after)
    }
}
