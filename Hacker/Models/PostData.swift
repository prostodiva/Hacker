//
//  PostData.swift
//  Hacker
//
//  Created by Rita Kattsyna on 9/29/25.
//


import Foundation

struct Results: Decodable {
    let hits: [Post]
}

struct Post: Decodable, Identifiable {
    var id: String {
        return objectID
    }
    let title: String
    let points: Int
    let url: String?
    let objectID: String
}
