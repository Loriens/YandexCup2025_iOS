//
//  JewelryMarketTests.swift
//  JewelryMarketTests
//

import Testing
import SnapshotTesting
@testable import JewelryMarket
import UIKit

struct JewelryMarketTests {
    
    @MainActor
    @Test func testViewControllerSnapshot() throws {
        let viewController = ViewController()
        assertSnapshot(
            of: viewController,
            as: .image(on: .iPhone13Pro),
            testName: "market_view_controller"
        )
    }
}
