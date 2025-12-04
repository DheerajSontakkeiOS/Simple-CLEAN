//
//  RemoteUserDataSource.swift
//  Simple-CLEAN
//
//  Created by MOBILE HUTT on 04/12/25.
//

import Foundation

struct RemoteUserDataSource {
    func fetchUser() -> UserDTO {
        return UserDTO(id: 11034, name: "Dheeraj", address: "Singapore", mobile: "9082386XXX")
    }
}
