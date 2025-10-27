//
//  PersonTwoInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct PersonTwoInfoView: View {
    
    @State private var trustee2FullName = ""
    @State private var trustee2Address = ""
    @State private var trustee2PhoneNumber = ""
    @State private var trustee2Email = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Trustee 2 : Full Name")
                TextField("Enter trustee 2 : full name...", text: $trustee2FullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 2 : Address")
                TextField("Enter trustee 2 : address...", text: $trustee2Address)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 2 : Phone Number")
                TextField("Enter trustee 2 : phone number...", text: $trustee2PhoneNumber)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 2 : Email")
                TextField("Enter trustee 2 : email...", text: $trustee2Email)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Button(action: {
                    
                }) {
                    Text("Enter Person 3 Info")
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
                    Text("+ DELETE PERSON")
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
    PersonTwoInfoView()
}
