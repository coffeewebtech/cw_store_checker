import Flutter
import UIKit
import XCTest

@testable import cw_store_checker

class RunnerTests: XCTestCase {
  func testGetSourceReturnsString() {
    let plugin = CwStoreCheckerPlugin()
    let call = FlutterMethodCall(methodName: "getSource", arguments: nil)
    let resultExpectation = expectation(description: "result")
    var received: Any?
    plugin.handle(call) { result in
      received = result
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
    XCTAssertTrue(received is String)
  }
}
