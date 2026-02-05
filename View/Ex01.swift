//
//  ContentView.swift
//  aula02
//
//  Created by Joao Trevisol on 03/02/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            Rectangle()
                .fill(.orange)
                .frame(width: 250, height:250)
                .cornerRadius(20)
            HStack(spacing:30){
                VStack(spacing:15){
                    Rectangle()
                        .fill(.yellow)
                        .frame(width: 80, height: 80)
                    Circle()
                        .fill(.blue)
                        .frame(width:80 ,height:80)
                }
                    Rectangle()
                        .fill(.green)
                        .frame(width: 80, height: 180)
                        .cornerRadius(35)
            }
            
        }
        .padding()
    }
}

struct Ex01_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
