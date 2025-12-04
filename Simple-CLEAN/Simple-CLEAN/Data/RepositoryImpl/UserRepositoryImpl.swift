//
//  UserRepositoryImpl.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

class UserRepositoryImpl: UserRepository {
    
    private let userDataSource = RemoteUserDataSource()
    
    func getUser() -> User {
        userDataSource.fetchUser().toDomain()
    }
}
