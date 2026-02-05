//
//  MockView.swift
//  aula02
//
//  Created by Aluno Mack on 05/02/26.
//

import SwiftUI

struct MockView: View {
    @State private var user: GitHubUser?
    
    
    var body: some View {
        VStack{
            Circle()
                .stroke()
                .frame(width: 150, height:150)
            Text("Nome")
                .bold()
            Text("bio")
            Spacer()
        }
        .task {
            try? user = await GitHubAPI.getUser()
        }
    }
            
}

#Preview {
    MockView()
}
