//
//  GitHubAPI.swift
//  aula02
//
//  Created by Aluno Mack on 05/02/26.
//
import SwiftUI
import Foundation

struct GitHubAPI{
    static func getUser() async throws -> GitHubUser{
        let endpoint = "https://api.github.com/users/JoaoTrevisol"
        
        
        
        guard let url = URL(string: endpoint) else{
            throw GHError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw GHError.invalidResponse
        }
                
        
                
        do{
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            return try decoder.decode(GitHubUser.self, from:data)
        }catch{
            throw GHError.invalidData
        }
    }
    
}
