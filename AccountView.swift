//
//  AccountView.swift
//  X-MOL
//
//  Created by Irene Tang on 8/11/25.
//

import SwiftUI

struct AccountView: View {
    // simple local settings stored on device
    @AppStorage("displayName") private var displayName = ""
    @AppStorage("institution") private var institution = ""
    @AppStorage("notificationsEnabled") private var notificationsEnabled = true

    var body: some View {
        NavigationStack {
            Form {
                Section("Profile") {
                    TextField("Display name", text: $displayName)
                    TextField("Institution", text: $institution)
                }
                Section("Preferences") {
                    Toggle("Notifications", isOn: $notificationsEnabled)
                }
            }
            .navigationTitle("Account")
        }
    }
}

