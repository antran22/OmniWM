// SPDX-License-Identifier: GPL-2.0-only
// Copyright (C) 2026 BarutSRB — https://github.com/BarutSRB/OmniWM

import AppKit

enum OmniWMBrandMark {
    static let statusItemSymbolName = "list.bullet"

    static func statusItemImage(pointSize: CGFloat) -> NSImage? {
        guard
            let image = NSImage(
                systemSymbolName: statusItemSymbolName,
                accessibilityDescription: "OmniWM"
            )
        else {
            return nil
        }

        let configured =
            image.withSymbolConfiguration(
                NSImage.SymbolConfiguration(pointSize: pointSize, weight: .regular)
            ) ?? image

        configured.isTemplate = true
        return configured
    }
}
