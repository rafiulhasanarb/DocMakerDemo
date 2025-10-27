//
//  ContentView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Doc Maker")
                    .font(Font.largeTitle.bold())
                    .fontWeight(Font.Weight.bold)
                    .foregroundStyle(Color(.appPrimary))
                
                Image("forest")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                
                NavigationLink(destination: SignUpView()) {
                    Text("Sign Up")
                        .font(.headline)
                        .foregroundStyle(Color(.white))
                        .frame(height: 40)
                        .frame(maxWidth: .infinity)
                        .background(Color(.appPrimary))
                        .cornerRadius(6)
                }
                .padding(.horizontal, 20)
                
                NavigationLink(destination: LoginView()) {
                    Text("Already have an account?")
                        .font(.subheadline)
                        .foregroundStyle(Color(.black))
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
