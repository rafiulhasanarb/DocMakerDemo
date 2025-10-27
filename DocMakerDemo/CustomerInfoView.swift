//
//  CustomerInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct CustomerInfoView: View {
    
    @State private var fullName = ""
    @State private var address = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                Text("Full Name")
                TextField("Enter full name...", text: $fullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Address")
                TextField("Enter Address", text: $address)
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
                    Text("Enter Spouse Info")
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
    CustomerInfoView()
}
