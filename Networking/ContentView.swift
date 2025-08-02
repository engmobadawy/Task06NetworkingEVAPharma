//
//  ContentView.swift
//  Networking
//
//  Created by amr.khafaga on 29/07/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        UserListView(viewModel: DIContainer.shared.makeUserListViewModel())
    }
}


