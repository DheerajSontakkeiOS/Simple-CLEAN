//
//  UserView.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import SwiftUI

struct UserView: View {
    
    @StateObject private var viewModel = AppContainer.shared.userViewModel
    
    var body: some View {
        VStack(spacing: 20) {
            if let user = viewModel.user {
                Text("ID: \(user.id)")
                Text("Name: \(user.name)")
            }else {
                Text("No User Found")
            }
        }
        .padding()
        .onAppear() {
            viewModel.loadUser()
        }
    }
}

#Preview {
    UserView()
}
