//
//  UserViewModel.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

class UserViewModel: ObservableObject {
    
    @Published var user: User?
    
    var getUserUseCase: GetUserUseCase
    
    init(getUserUseCase: GetUserUseCase) {
        self.getUserUseCase = getUserUseCase
    }
    
    func loadUser() {
        self.user = self.getUserUseCase.execute()
    }
}
