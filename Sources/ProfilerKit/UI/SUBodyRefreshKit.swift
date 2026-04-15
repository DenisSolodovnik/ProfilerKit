//
//  SUBodyRefreshKit.swift
//  ProfilerKit
//
//  Created by Денис Солодовник on 15.04.2026.
//

import SwiftUI

public struct SUBodyRefreshKit<V: View> {

    func logRefreshes() {
        V._printChanges()
    }
}
