//
//  BruteForceTests.swift
//  NavigationUnitTests
//
//  Created by Dmitrii Varlakhanov on 3/13/26.
//

import XCTest
import Foundation
@testable import Navigation

final class BruteForceTests: XCTestCase {

    // MARK: - Set up

    override func setUpWithError() throws {}

    // MARK: - Tear down

    override func tearDownWithError() throws {}

    // MARK: - Tests

    func testCharacterAtFirstTest() throws {
        // arrange
        let expectedResult: Character = "c"

        // act
        let actualResult = BruteForce().characterAt(index: 2, ["a", "b", "c", "d", "e"])

        // assert
        XCTAssertEqual(expectedResult, actualResult)
    }

    func testCharacterAtSecondTest() throws {
        // arrange
        let expectedResult: Character = "a"

        // act
        let actualResult = BruteForce().characterAt(index: 0, ["a", "b", "c", "d", "e"])

        // assert
        XCTAssertEqual(expectedResult, actualResult)
    }
}
