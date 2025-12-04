//
//  AppContainer.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

class AppContainer {
    
    static let shared = AppContainer()
    
    private init() {}
    
    private let userRepository = UserRepositoryImpl()
    
    lazy var getUserUseCase = GetUserUseCase(repository: userRepository)
    
    lazy var userViewModel = UserViewModel(getUserUseCase: getUserUseCase)
}
