//
//  ContentView.swift
//  Hacker
//
//  Created by Rita Kattsyna on 9/29/25.
//

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var networkManager = NetworkManager()
    
    var body: some View {
        NavigationView {
            //for every post in array of posts...
            List(networkManager.posts) { post in
                Text(String(post.points))
                Text(post.title)
            }
            .navigationBarTitle("HACKER NEWS")
        }
        .onAppear(perform: {
            self.networkManager.fetchData()
        })
        .padding()
    }
}

#Preview {
    ContentView()
}

