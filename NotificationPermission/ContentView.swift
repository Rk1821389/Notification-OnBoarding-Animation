//
//  ContentView.swift
//  NotificationPermission
//
//  Created by SRH on 28/11/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        let config = NotificationOnboardingConfig(
            title: "Stay Connected with\nPush Notifications",
            content: "We will send you push notifications to keep you updated on the latest news and updates.",
            notificationTitle: "Hello iJustine!",
            notificationContent: "Lorem ipsum is simply dummy text of the printing and typesetting industry.",
            primaryButtonTitle: "Continue",
            secondaryButtonTitle: "Ask me Later"
        )
        
//        NavigationStack {
//            List {
//                
//            }
//            .navigationTitle("Notification")
//        }
        
        NotificationOnboarding(config: config) {
            ///Your App Logo!
            Image(systemName: "applelogo")
                .font(.title2)
                .foregroundStyle(.background)
                .frame(width: 40, height: 40)
                .background(.primary)
                .clipShape(.rect(cornerRadius: 12))
        } onPermissionChange: { isApproved in
            print(isApproved)
        } onPrimaryButtonTap: {
            print("Primary Tap")
        } onSecondaryButtonTap: {
            print("Secondary Tap")
        }

    }
}

#Preview {
    ContentView()
}
