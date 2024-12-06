//
//  CurrentUserProfileView.swift
//  TinderSwiftUI
//
//  Created by Norman Arauz on 10/11/24.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
    @State var showEditProfile: Bool = false
    let user: User
    
    var body: some View {
        NavigationStack {
            List {
                // Header
                CurrentUserProfileHeaderView(user: user)
                    .onTapGesture { showEditProfile.toggle() }
                // Account Info
                Section("Account Information") {
                    HStack {
                        Text("Name")
                        Spacer()
                        Text(user.fullName)
                    }
                    HStack {
                        Text("Email")
                        Spacer()
                        Text(user.email)
                    }
                }
                
                // Legal
                Section("Legal") {
                    Text("Terms of service")
                }
                
                // Logout/Delete
                
                Section {
                    Button("Logout") {
                        print("Logout")
                    }
                    Button("Delete account") {
                        print("Logout")
                    }
                }
                .foregroundStyle(.red)
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .fullScreenCover(isPresented: $showEditProfile) {
            EditProfileView(user: user)
        }
    }
}

#Preview {
    CurrentUserProfileView(user: MockData.users[0])
}
