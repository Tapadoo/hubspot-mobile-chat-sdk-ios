// UnreadCountStore.swift
// Hubspot Mobile SDK
//
// Copyright © 2026 Hubspot, Inc.

import Foundation
import UIKit
import UserNotifications

/// A Store / Repository for the unread conversation count. Initially this will be set by any incoming push notifications, but may be kept in sync by other means in future
@MainActor
public class UnreadCountStore {

    /// Use this property for any in app badging
    public private(set) var unreadCount: Int = 0

    /// true when count is non zero
    public var hasUnread: Bool {
        unreadCount > 0
    }

    /// Set the count, optionally also updating the app badge value
    /// - Parameters:
    ///   - count: The count to set
    ///   - updateAppBadge: if true set the app badge to `count`
    public func setCount(_ count: Int, updateAppBadge: Bool) {
        self.unreadCount = count
        if updateAppBadge {
            if #available(iOS 16.0, *) {
                UNUserNotificationCenter.current().setBadgeCount(count)
            } else {
                // Fallback on earlier versions
                UIApplication.shared.applicationIconBadgeNumber = count
            }
        }
    }

    /// Clear the count by setting it to zero
    /// - Parameter updateAppBadge: when true, app badge is set to zero also
    public func clearCount(updateAppBadge: Bool) {
        self.unreadCount = 0
        if updateAppBadge {
            if #available(iOS 16.0, *) {
                UNUserNotificationCenter.current().setBadgeCount(0)
            } else {
                // Fallback on earlier versions
                UIApplication.shared.applicationIconBadgeNumber = 0
            }
        }
    }

}
