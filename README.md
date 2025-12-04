# CLEAN Architecture – iOS Swift POC

A simple, easy-to-understand Proof of Concept demonstrating CLEAN Architecture in an iOS project. This POC contains all layers with minimal code to show how data flows clearly from UI → Domain → Data.

---

## 📂 Project Structure

```
CLEAN-POC/
├── Presentation /
│   ├── View /
│   │   └── UserView.swift
│   ├── ViewModel /
│   │   └── UserViewModel.swift
│   └── DI /
│       └── AppContainer.swift
│
├── Domain /
│   ├── Entities /
│   │   └── User.swift
│   ├── UseCases /
│   │   └── GetUserUseCase.swift
│   └── Repository /
│       └── UserRepository.swift
│
├── Data /
│   ├── RepositoryImpl /
│   │   └── UserRepositoryImpl.swift
│   ├── DataSource /
│   │   └── RemoteUserDataSource.swift
│   └── Models /
│       └── UserDTO.swift
│
└── README.md
```

---

# 🧠 Explanation of All Layers

## **1. Presentation Layer (SwiftUI Views + ViewModel)**

* Contains UI (`View`) and logic to bind UI and UseCases (`ViewModel`)
* Never imports **Data layer** directly
* Talks only to **UseCase classes**

### **UserView.swift**

```swift
import SwiftUI

struct UserView: View {
    @StateObject private var viewModel = AppContainer.shared.userViewModel

    var body: some View {
        VStack(spacing: 20) {
            if let user = viewModel.user {
                Text("ID: \(user.id)")
                Text("Name: \(user.name)")
            } else {
                Text("No User Found")
            }

            Button("Load User") {
                viewModel.loadUser()
            }
        }
        .padding()
    }
}
```

### **UserViewModel.swift**

```swift
import Foundation

class UserViewModel: ObservableObject {
    @Published var user: User?

    private let getUserUseCase: GetUserUseCase

    init(getUserUseCase: GetUserUseCase) {
        self.getUserUseCase = getUserUseCase
    }

    func loadUser() {
        self.user = getUserUseCase.execute()
    }
}
```

---

## **2. Domain Layer (Business Rules)**

* No UIKit, no SwiftUI, no networking, no database
* Contains core business rules

### **Entity – User.swift**

```swift
struct User {
    let id: Int
    let name: String
}
```

### **Repository Protocol – UserRepository.swift**

```swift
protocol UserRepository {
    func getUser() -> User
}
```

### **UseCase – GetUserUseCase.swift**

```swift
class GetUserUseCase {
    private let repository: UserRepository

    init(repository: UserRepository) {
        self.repository = repository
    }

    func execute() -> User {
        return repository.getUser()
    }
}
```

---

## **3. Data Layer (Implementations + APIs + DTOs)**

* Implements repositories defined in Domain
* Converts DTO → Entity

### **Remote Data Source – RemoteUserDataSource.swift**

```swift
struct RemoteUserDataSource {
    func fetchUser() -> UserDTO {
        return UserDTO(id: 1, name: "John Doe")
    }
}
```

### **DTO Model – UserDTO.swift**

```swift
struct UserDTO {
    let id: Int
    let name: String

    func toDomain() -> User {
        return User(id: id, name: name)
    }
}
```

### **Repository Implementation – UserRepositoryImpl.swift**

```swift
class UserRepositoryImpl: UserRepository {
    private let remoteSource = RemoteUserDataSource()

    func getUser() -> User {
        return remoteSource.fetchUser().toDomain()
    }
}
```

---

## **4. Dependency Injection – AppContainer.swift**

```swift
class AppContainer {
    static let shared = AppContainer()

    private init() {}

    private let userRepository = UserRepositoryImpl()

    lazy var getUserUseCase = GetUserUseCase(repository: userRepository)

    lazy var userViewModel = UserViewModel(getUserUseCase: getUserUseCase)
}
```

---

# 📘 README.md (Included Here)

## CLEAN Architecture – iOS Swift POC

This repository demonstrates a simple and clean implementation of **CLEAN Architecture** in Swift using SwiftUI.

### 🔥 What You’ll Learn

* How to properly separate layers (Presentation, Domain, Data)
* How to use UseCases
* How to implement repositories & data sources
* How dependency injection works
* How to keep UI independent from Data layer

### 🛠 Layers Overview

| Layer            | Responsibility                                              |
| ---------------- | ----------------------------------------------------------- |
| **Presentation** | SwiftUI Views + ViewModels                                  |
| **Domain**       | Business rules, UseCases, Entites, Repositories (protocols) |
| **Data**         | API/Database implementations, DTO conversion                |

### ▶️ Flow

```
View → ViewModel → UseCase → Repository → Data Source → DTO → Entity → ViewModel → View
```

### 🚀 How to Run

1. Create a new SwiftUI project
2. Copy the folders into the project
3. Set `UserView()` as the root view
4. Run the project

### 👨‍💻 Author

Created as a simple POC for clean architecture demonstration.

---

If you want, I can generate the **full Xcode project**, a **ZIP download**, or a **GitHub-ready folder with multiple files**. Let me know!
