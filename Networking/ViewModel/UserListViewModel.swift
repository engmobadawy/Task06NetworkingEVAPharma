//
//  UserListViewModel.swift
//  Networking
//
//  Created by MAC on 03/08/2025.
//

import Foundation
import Combine

class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let userRepository: UserRepoProtocol
    private var cancellables: Set<AnyCancellable> = []

    init(userRepository: UserRepoProtocol) {
        self.userRepository = userRepository
    }

    @MainActor
    func fetchUsers() async {
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedUsers = try await userRepository.fetchUsers()
            self.users = fetchedUsers
        } catch {
            self.errorMessage = error.localizedDescription
        }

        self.isLoading = false
    }
}
