//
//  SpouseInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct SpouseInfoView: View {
    
    @State private var spouseName = ""
    @State private var fullName = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Name")
                TextField("Enter name...", text: $spouseName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Spouse Full Name")
                TextField("Enter spouse full name...", text: $fullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Email")
                TextField("Enter email...", text: $email)
                    .textFieldStyle(CustomTextFieldStyle())
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Phone")
                TextField("Enter phone...", text: $phoneNumber)
                    .textFieldStyle(CustomTextFieldStyle())
                    .keyboardType(.phonePad)
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                NavigationLink(destination: SignUpView()) {
                    Text("Add Children Info")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.primaryButton)
                        .cornerRadius(6)
                }
                .frame(maxWidth: .infinity)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    SpouseInfoView()
}
