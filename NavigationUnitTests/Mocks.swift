//
//  Mocks.swift
//  NavigationUnitTests
//
//  Created by Dmitrii Varlakhanov on 3/12/26.
//

import Foundation
@testable import Navigation

class FeedModelMock: FeedModelProtocol {

    let secretWord: String = "true"

    func check(wordToCheck: String) -> Bool {
        wordToCheck == secretWord
    }
}
