//
//  PersonOneInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct PersonOneInfoView: View {
    
    @State private var trustee1FullName = ""
    @State private var trustee1Address = ""
    @State private var trustee1PhoneNumber = ""
    @State private var trustee1Email = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Trustee 1: Full Name")
                TextField("Enter trustee 1 : full name...", text: $trustee1FullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 1 : Address")
                TextField("Enter trustee 1 : address...", text: $trustee1Address)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 1 : Phone Number")
                TextField("Enter trustee 1 : phone number...", text: $trustee1PhoneNumber)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 1: Email")
                TextField("Enter trustee 1 : email...", text: $trustee1Email)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Button(action: {
                    
                }) {
                    Text("Enter Person 2 Info")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.primaryButton)
                        .cornerRadius(6)
                }
                .padding(.top)
                .padding(.bottom, 8)
                .frame(maxWidth: .infinity)
                
                NavigationLink(destination: ChildListView()) {
                    Text("+ ADD PERSON")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.appPrimary)
                        .cornerRadius(6)
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    PersonOneInfoView()
}
