//
//  FeedViewModelTests.swift
//  NavigationUnitTests
//
//  Created by Dmitrii Varlakhanov on 3/12/26.
//

import XCTest
@testable import Navigation

final class FeedViewModelTests: XCTestCase {

    // MARK: - Set up

    override func setUpWithError() throws {}

    // MARK: - Tear down

    override func tearDownWithError() throws {}

    // MARK: - Tests

    func testToFeedModelWhenTrue() throws {
        // arrange
        let expectedResult = true

        // act
        let actualResult = FeedViewModel().toFeedModel(feedModel: FeedModelMock(), wordToCheck: "true")

        // assert
        XCTAssertEqual(expectedResult, actualResult)
    }

    func testToFeedModelWhenFalse() throws {
        // arrange
        let expectedResult = false

        // act
        let actualResult = FeedViewModel().toFeedModel(feedModel: FeedModelMock(), wordToCheck: "false")

        // assert
        XCTAssertEqual(expectedResult, actualResult)
    }
}
