// SPDX-License-Identifier: GPL-3.0-only
// Copyright (C) 2026 huamidev
import SwiftUI

@main
struct WCLabApp: App {
    /// 开屏公告弹窗：每次冷启动显示，点「我已了解」关闭。不落盘、不影响其他逻辑。
    @State private var showsAnnouncement = true

    init() {
        _ = WCConsumeSavedSandboxTokens()
    }

    var body: some Scene {
        WindowGroup {
            ZStack {
                ContentView()
                if showsAnnouncement {
                    AnnouncementPopupView {
                        withAnimation(.easeOut(duration: 0.2)) {
                            showsAnnouncement = false
                        }
                    }
                    .transition(.opacity)
                    .zIndex(1)
                }
            }
        }
    }
}
