//
//  UserAPI.swift
//  Networking
//
//  Created by MAC on 03/08/2025.
//


import Foundation




enum ProductAPI: APIEndPoint {
    case getProducts
    
    var path: String {
        switch self {
        case .getProducts:
            return "/Products"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .getProducts:
            return .get
        }
    }
    
    var parameters: [String : Any]?{
        switch self {
        case .getProducts:
            return nil
        }
    }
    var headers: [String : String]? {
        switch self {
        case .getProducts:
            return nil
        }
    }
}
