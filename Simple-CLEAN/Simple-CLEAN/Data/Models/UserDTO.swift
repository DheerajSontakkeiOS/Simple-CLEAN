//
//  UserDTO.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

struct UserDTO {
    var id: Int
    var name: String
    var address: String
    var mobile: String
    
    func toDomain() -> User {
        return User(id: self.id, name: self.name, address: self.address, mobileNumber: self.mobile)
    }
}
