//
//  ContentView.swift
//  komiku_carethree
//
//  Created by tc4b28 on 11/06/26.
//

import SwiftUI

struct ContentView: View {

    @State private var loggedInUser: User? = nil

    var body: some View {
        if let user = loggedInUser {
            KategoriView(user: user)
        } else {
            LoginView(loggedInUser: $loggedInUser)
        }
    }
}

#Preview {
    ContentView()
}

