//
//  ContentView.swift
//  bootcamp1
//
//  Created by Vepa Babayev on 2026. 03. 27..
//

import SwiftUI

struct ContentView: View {
    
    @State var playerCard = "card13"
    @State var cpuCard = "card10"
    @State var playerScore = 0
    @State var cpuScore = 0
    
    var body: some View {
        ZStack {
            Image("background-plain")
            VStack{
                Spacer()
                Image("logo")
                Spacer()
                HStack{
                    Spacer()
                    Image(playerCard)
                    Spacer()
                    Image(cpuCard)
                    Spacer()
                }
                Spacer()
                Button {
                    dealCards()
                } label: {
                    Image("button")
                }
                Spacer()
                HStack {
                    Spacer()
                    VStack{
                        Text("Player").font(.headline)
                        Text(String(playerScore)).font(.largeTitle)
                    }
                    Spacer()
                    VStack{
                        Text("CPU").font(.headline)
                        Text(String(cpuScore)).font(.largeTitle)
                    }
                    Spacer()
                }
                .foregroundStyle(.white)
                Spacer()
            }
        }
        
    }
    
    func dealCards(){
        var playerValue = Int.random(in: 2...14)
        var cpuValue = Int.random(in: 2...14)
        
        
        playerCard = "card" + String(playerValue)
        cpuCard = "card" + String(cpuValue)
        
        if playerValue > cpuValue{
            playerScore += 1
        } else if cpuValue>playerValue {
            cpuScore += 1
        } else {
            playerScore += 1
            cpuScore += 1
        }
    }
}

#Preview {
    ContentView()
}
