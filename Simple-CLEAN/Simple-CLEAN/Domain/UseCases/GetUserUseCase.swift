//
//  GetUserUseCase.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

class GetUserUseCase {
    private let repository: UserRepository
    
    init(repository: UserRepository) {
        self.repository = repository
    }
    
    func execute() -> User {
        return self.repository.getUser()
    }
}
