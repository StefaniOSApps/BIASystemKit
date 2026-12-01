//
//  Created by Stefan Nebel on 01.12.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Foundation
import Testing

struct LoadedLibrariesTests {
    @Test
    func `a library that is already loaded is listed`() {
        // Act
        let paths = LoadedLibraries.paths

        // Assert
        #expect(paths.contains { $0.hasSuffix("/Foundation") })
    }

    @Test
    func `a library that is loaded later is listed`() throws {
        // Arrange
        let library = "/usr/lib/libexslt.0.dylib"
        try #require(!LoadedLibraries.paths.contains { $0.hasSuffix(library) })

        // Act
        let handle = try #require(dlopen(library, RTLD_NOW))
        defer { dlclose(handle) }

        // Assert
        #expect(LoadedLibraries.paths.contains { $0.hasSuffix(library) })
    }
}
