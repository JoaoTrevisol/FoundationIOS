//
//  Exercicio02_.swift
//  aula02
//
//  Created by Joao Trevisol on 03/02/26.
//

import SwiftUI

struct Exercicio02_: View {
    @State var number: Int = 0
    var body: some View {
        VStack{
            Text("\(number)")
                .font(.largeTitle)
            Button("+"){
                number += 1
            }
            .buttonStyle(.bordered)
        }
    }
}

struct Ex02_Previews: PreviewProvider {
    static var previews: some View {
        Exercicio02_()
    }
}
