//
//  FeedModelProtocol.swift
//  Navigation
//
//  Created by Dmitrii Varlakhanov on 3/12/26.
//

import Foundation

protocol FeedModelProtocol {

    var secretWord: String { get }

    func check(wordToCheck: String) -> Bool
}
