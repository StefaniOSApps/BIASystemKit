//
//  Created by Stefan Nebel on 30.11.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

@testable import BIASystemKit
import Foundation
import Testing

struct SecureHelperTests {
    @Test(arguments: [
        "/Applications/Cydia.app",
        "/Applications/Sileo.app",
        "/Applications/Zebra.app",
        "/Library/MobileSubstrate/MobileSubstrate.dylib",
        "/private/var/lib/apt",
        "/usr/lib/TweakInject",
        "/usr/lib/systemhook.dylib",
        "/var/jb"
    ])
    func `a file of a jailbreak is found`(file: String) {
        // Act
        let isJailBroken = SecureHelper.isJailBroken(exists: { $0 == file }, libraries: { [] })

        // Assert
        #expect(isJailBroken)
    }

    @Test(arguments: [
        "/Library/MobileSubstrate/DynamicLibraries/Tweak.dylib",
        "/Library/TweakInject/Tweak.dylib",
        "/cores/binpack/usr/lib/systemhook.dylib",
        "/private/preboot/0123456789ABCDEF/dopamine-AbCdEf/procursus/usr/lib/libellekit.dylib",
        "/private/var/containers/Bundle/Application/.jbroot-0123456789ABCDEF/usr/lib/roothideinit.dylib",
        "/usr/lib/TweakInject.dylib",
        "/usr/lib/systemhook.dylib",
        "/var/jb/usr/lib/libellekit.dylib"
    ])
    func `a library of a jailbreak is found`(library: String) {
        // Act
        let isJailBroken = SecureHelper.isJailBroken(exists: { _ in false }, libraries: { [library] })

        // Assert
        #expect(isJailBroken)
    }

    @Test(arguments: [
        "/System/Library/Frameworks/UIKit.framework/UIKit",
        "/private/preboot/Cryptexes/OS/System/Library/Frameworks/WebKit.framework/WebKit",
        "/private/var/containers/Bundle/Application/0A1B/App.app/Frameworks/CydiaSubstrate.framework/CydiaSubstrate",
        "/usr/lib/libobjc.A.dylib"
    ])
    func `a library of the system or the app is no trace`(library: String) {
        // Act
        let isJailBroken = SecureHelper.isJailBroken(exists: { _ in false }, libraries: { [library] })

        // Assert
        #expect(!isJailBroken)
    }

    @Test
    func `the loaded libraries of this process are no trace`() {
        // Act
        let libraries = SecureHelper.loadedLibraries

        // Assert
        #expect(libraries.contains { $0.hasSuffix("/Foundation") })
        #expect(!SecureHelper.isJailBroken(exists: { _ in false }, libraries: { libraries }))
    }

    @Test
    func `a symbolic link exists even without its target`() throws {
        // Arrange
        let link = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString).path
        try FileManager.default.createSymbolicLink(atPath: link, withDestinationPath: link + "-missing")
        defer { try? FileManager.default.removeItem(atPath: link) }

        // Act
        let exists = SecureHelper.exists(link)

        // Assert
        #expect(exists)
    }

    @Test
    func `a directory exists`() {
        // Act
        let exists = SecureHelper.exists(FileManager.default.temporaryDirectory.path)

        // Assert
        #expect(exists)
    }

    @Test
    func `a missing file does not exist`() {
        // Act
        let exists = SecureHelper.exists("/\(UUID().uuidString)")

        // Assert
        #expect(!exists)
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
