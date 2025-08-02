//
//  User.swift
//  Networking
//
//  Created by MAC on 02/08/2025.
//


struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let username: String
    let phone: String?
    let website: String
}
