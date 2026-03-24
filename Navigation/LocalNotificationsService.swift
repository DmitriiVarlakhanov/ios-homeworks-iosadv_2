//
//  LocalNotificationsService.swift
//  Navigation
//
//  Created by Dmitrii Varlakhanov on 3/21/26.
//

import Foundation
import UserNotifications

class LocalNotificationsService {

    // MARK: - Private

    private func registerUpdatesCategory() {
        let action = UNNotificationAction(identifier: "update", title: "Get latest update")

        let category = UNNotificationCategory(identifier: "updates", actions: [action], intentIdentifiers: [])

        UNUserNotificationCenter.current().setNotificationCategories([category])
    }

    // MARK: - Public

    func registerForLatestUpdatesIfPossible() {
        self.registerUpdatesCategory()

        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
            if let error = error as NSError? {
                print(error.localizedDescription)

                return
            }

            if granted == true {
                print("Authorization for local notifications is granted")
            } else {
                print("Authorization for local notifications is not granted")

                return
            }
        }

        let content = UNMutableNotificationContent()
        content.title = "Обновление"
        content.body = "Посмотрите последние обновления"
        content.sound = .default
        content.categoryIdentifier = "updates"

        let dateTriggerComponents = NSDateComponents()
        dateTriggerComponents.hour = 19
        dateTriggerComponents.minute = 00

        let trigger = UNCalendarNotificationTrigger(
            dateMatching: dateTriggerComponents as DateComponents,
            repeats: true
        )

        let request = UNNotificationRequest(
            identifier: "7pmLatestUpdateNotificationID",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error as NSError? {
                print(error.localizedDescription)

                return
            } else {
                print("Notification request was added")
            }
        }
    }
}
