//
//  Created by Stefan Nebel on 30.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

import Foundation

public enum SecureHelper {
    /// Package managers, tweak loaders and the directories a jailbreak installs into.
    private static let files = [
        "/Applications/Cydia.app",
        "/Applications/Sileo.app",
        "/Applications/Zebra.app",
        "/Library/MobileSubstrate/MobileSubstrate.dylib",
        "/private/var/lib/apt",
        "/usr/lib/TweakInject",
        "/usr/lib/systemhook.dylib",
        "/var/jb"
    ]

    /// Parts of the paths from which a jailbreak loads libraries into apps.
    private static let libraryLocations = [
        "/.jbroot-",
        "/Library/MobileSubstrate/",
        "/Library/TweakInject/",
        "/procursus/",
        "/usr/lib/TweakInject",
        "/usr/lib/systemhook.dylib",
        "/var/jb/"
    ]

    /// Whether the device shows traces of a jailbreak. Always `false` in the simulator and on a Mac.
    ///
    /// A jailbreak can hide its traces, so `false` does not prove that the device is untouched.
    public static var isJailBroken: Bool {
        runsOnDevice && isJailBroken(exists: exists, libraries: { LoadedLibraries.paths })
    }

    private static var runsOnDevice: Bool {
        #if targetEnvironment(simulator)
            false
        #else
            !ProcessInfo.processInfo.isMacCatalystApp
        #endif
    }

    static func isJailBroken(exists: (String) -> Bool, libraries: () -> Set<String>) -> Bool {
        files.contains(where: exists) || libraries().contains { library in
            libraryLocations.contains { strstr(library, $0) != nil }
        }
    }

    /// Whether there is a file, a directory or a symbolic link, even if the target of the link is out of reach.
    static func exists(_ path: String) -> Bool {
        FileManager.default.fileExists(atPath: path)
            || (try? FileManager.default.destinationOfSymbolicLink(atPath: path)) != nil
    }
}
