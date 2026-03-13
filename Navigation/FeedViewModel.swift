//
//  FeedViewModel.swift
//  Navigation
//
//  Created by Dmitrii Varlakhanov on 11/4/25.
//

import Foundation
import UIKit

class FeedViewModel {

    weak var feedViewController: FeedViewController?

    func toPostViewController() {
        let postViewController = PostViewController()
        postViewController.post = self.feedViewController!.post
        self.feedViewController!.navigationController?.pushViewController(postViewController, animated: true)
    }

    func toAudioPlayerViewController() {
        let audioPlayerViewController = AudioPlayerViewController()
        self.feedViewController!.navigationController?.pushViewController(audioPlayerViewController, animated: true)
    }

    func toFeedModel(feedModel: FeedModelProtocol, wordToCheck: String) -> Bool {
        if feedModel.check(wordToCheck: wordToCheck) {
            if self.feedViewController == nil {
                return true
            } else {
                self.feedViewController!.checkingResultLabel.backgroundColor = .systemGreen
                return true
            }
        } else {
            if self.feedViewController == nil {
                return false
            } else {
                self.feedViewController!.checkingResultLabel.backgroundColor = .systemRed
                return false
            }
        }
    }
}
