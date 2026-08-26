// SPDX-License-Identifier: GPL-2.0-only
// Copyright (C) 2026 BarutSRB — https://github.com/BarutSRB/OmniWM

import Foundation
@testable import OmniWM
import OmniWMIPC
import XCTest

final class RescanCommandContractTests: XCTestCase {
    func testRescanWindowsSpecRegistered() throws {
        let spec = try XCTUnwrap(ActionCatalog.spec(for: .rescanWindows))

        XCTAssertEqual(spec.id, "rescanWindows")
        XCTAssertEqual(spec.command, .rescanWindows)
        XCTAssertEqual(spec.title, "Rescan Windows")
        XCTAssertEqual(spec.category, .layout)
        XCTAssertEqual(spec.layoutCompatibility, .shared)
        XCTAssertEqual(spec.defaultBinding, .unassigned)
        XCTAssertNil(spec.ipcCommandName)
        XCTAssertNil(spec.ipcDescriptor)
    }

    func testActionSpecIDsRemainUniqueWithRescanAdded() {
        let ids = ActionCatalog.allSpecs().map(\.id)

        XCTAssertEqual(ids.count, Set(ids).count)
        XCTAssertTrue(ids.contains("rescanWindows"))
    }
}
