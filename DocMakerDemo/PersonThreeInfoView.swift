//
//  PersonThreeInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct PersonThreeInfoView: View {
    
    @State private var trustee3FullName = ""
    @State private var trustee3Address = ""
    @State private var trustee3PhoneNumber = ""
    @State private var trustee3Email = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Trustee 3 : Full Name")
                TextField("Enter trustee 3 : full name...", text: $trustee3FullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 3 : Address")
                TextField("Enter trustee 2 : address...", text: $trustee3Address)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 3 : Phone Number")
                TextField("Enter trustee 3 : phone number...", text: $trustee3PhoneNumber)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Trustee 3 : Email")
                TextField("Enter trustee 3 : email...", text: $trustee3Email)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Button(action: {
                    
                }) {
                    Text("Generate Files")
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
    PersonThreeInfoView()
}
