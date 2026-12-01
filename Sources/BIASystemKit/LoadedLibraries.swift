//
//  Created by Stefan Nebel on 01.12.26.
//  Copyright © 2026 Best-iOS-Apps. All rights reserved.
//

import Foundation
import MachO

/// The libraries of the process, including those that are loaded after the first access.
enum LoadedLibraries {
    static var paths: Set<String> {
        _ = registration
        return storage.paths
    }

    private static let storage = PathStorage()

    /// A library that is loaded during the first registration can be missing there, the second one lists it.
    private static let registration: Void = {
        for _ in 1 ... 2 {
            _dyld_register_func_for_add_image { header, _ in
                var info = Dl_info()
                guard let header, dladdr(header, &info) != 0, let path = info.dli_fname else { return }

                storage.insert(String(cString: path))
            }
        }
    }()
}

private final class PathStorage: @unchecked Sendable {
    private let lock = NSLock()
    private var storedPaths: Set<String> = []

    var paths: Set<String> {
        lock.withLock { storedPaths }
    }

    func insert(_ path: String) {
        lock.withLock { _ = storedPaths.insert(path) }
    }
}
