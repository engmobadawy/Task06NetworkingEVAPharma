//
//  UserAPI.swift
//  Networking
//
//  Created by MAC on 03/08/2025.
//


enum UserAPI: APIEndPoint {
    
    case getUsers
    case getUserDetails(id: Int)
    case createUser(user: User)
    case updateUser(id: Int)
    case deleteUser(id: Int)
    

    var path: String {
        switch self {
        case .getUsers:
            return "/users"
        case .getUserDetails(let id):
            return "/users/\(id)"
        case .createUser:
            return "/users"
        case .updateUser(let id):
            return "/users/\(id)"
        case .deleteUser(let id):
            return "/users/\(id)"
        }
    }
    
    var httpMethod: HTTPMethod {
        switch self {
        case .getUsers:
            return .get
        case .getUserDetails:
            return .get
        case .createUser:
            return .post
        case .updateUser(_):
            return .put
        case .deleteUser(_):
            return .delete
        }
    }
    
    var parameters: [String : Any]? {
        switch self {
        case .createUser(user: let user):
            return ["name" : user.name, "email": user.email, "username": user.username, "phone": user.phone ?? "", "website": user.website]
        case .updateUser(let id):
            return ["id": id]
        default :
            return nil
        }
        
    }
    
    var headers: [String : String]? {
        switch self {
        case .getUsers:
            return ["platform": "iOS"]
        default:
            return nil
        }
    }
    
}