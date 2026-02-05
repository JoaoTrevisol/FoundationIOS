//
//  GitHubUser.swift
//  aula02
//
//  Created by Aluno Mack on 05/02/26.
//

import Foundation


struct GitHubUser: Codable{
    let login: String
    let avatarUrl: String
    let name: String
    let bio: String
    let publicRepos: Int
    let followers: Int
}
