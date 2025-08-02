//
//  APIConfiguration.swift
//  Networking
//
//  Created by amr.khafaga on 29/07/2025.
//

import Foundation

protocol APIConfiguration {
    var baseURL: URL { get }
    var defaultHeaders: [String: String] { get }
    var timeoutInterval: TimeInterval { get }
}
//https://jsonplaceholder.typicode.com /Users / User /
//["Accept": "Application/Json", "platform" : "iOS", "version" : "1.0"]
