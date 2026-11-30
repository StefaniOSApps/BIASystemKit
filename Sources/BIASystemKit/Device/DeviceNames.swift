//
//  Created by Stefan Nebel on 14.06.20.
//  Copyright © 2020 Best-iOS-Apps. All rights reserved.
//

/// The names of the devices by model identifier. The sources are listed in CONTRIBUTING.md.
enum DeviceNames {
    static let all = [iPhone, iPad, iPodTouch, appleWatch, appleTV, appleVision].reduce(into: [:]) { names, family in
        names.merge(family) { name, _ in name }
    }

    static func name(for modelName: String) -> String? {
        all[modelName]
    }
}
