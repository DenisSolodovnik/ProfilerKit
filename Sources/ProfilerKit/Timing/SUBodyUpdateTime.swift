//
//  SUBodyUpdateTime.swift
//  ProfilerKit
//
//  Created by Денис Солодовник on 15.04.2026.
//

import os
import SwiftUI

extension View {

    func logBodyUpdateTime() -> some View {
        modifier(SUBodyUpdateTimeViewModifier())
    }
}

struct SUBodyUpdateTimeViewModifier: ViewModifier {

    let log = OSLog(subsystem: "com.app", category: "performance")

    func body(content: Content) -> some View {
        let signpostID = OSSignpostID(log: log)

        os_signpost(.begin, log: log, name: "HeavyView.body", signpostID: signpostID)
        defer {
            os_signpost(.end, log: log, name: "HeavyView.body", signpostID: signpostID)
        }
        return content
    }
}
