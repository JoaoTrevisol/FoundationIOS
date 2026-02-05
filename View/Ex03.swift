//
//  Ex03.swift
//  aula02
//
//  Created by Aluno Mack on 04/02/26.
//
import SwiftUI

struct Ex03: View {
    let nomes = ["João", "José"]
    @State var nome = ("Léo")
    
    var body: some View {
        NavigationStack{
            List{
                NavigationLink {
                    View2(nome:$nome)
                    } label: {
                        Text(nome)
                            .font(.title)
                    }
                }
            }
        }
    }

struct View2: View{
    @Binding var nome: String
    
    
    var body: some View{
        Form{
            TextField("Nome", text: $nome)
                .font(.title)
                .foregroundColor(.red)
        }
    }
}

struct Ex03_Previews: PreviewProvider {
    static var previews: some View {
        Ex03()
    }
}
