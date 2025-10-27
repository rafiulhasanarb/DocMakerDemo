//
//  LoginView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var isPasswordVisible = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()
                // Header
                VStack {
                    Text("Doc Maker")
                        .font(Font.largeTitle.bold())
                        .fontWeight(Font.Weight.bold)
                        .foregroundStyle(Color(.white))
                }
                //.padding(.top, 40)
                
                GroupBox {
                    Text("Log In")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(Color(.appPrimary))
                        //.padding(.bottom)
                        .padding(.top)
                    
                    // Form Fields
                    VStack(alignment: .leading, spacing: 12) {
                        // Email Field
                        Text("Email")
                        TextField("Email", text: $email)
                            .textFieldStyle(CustomTextFieldStyle())
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)                        
                            .padding(.bottom)
                        
                        // Password Field
                        Text("Password")
                        ZStack(alignment: .trailing) {
                            //if isPasswordVisible {
                                //TextField("Enter password...", text: $password)
                            //} else {
                                SecureField("Enter password...", text: $password)
                            //}
                            /*
                            Button(action: {
                                isPasswordVisible.toggle()
                            }) {
                                Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                                    .foregroundColor(.gray)
                            }
                            .padding(.trailing, 16)
                            */
                        }
                        .textFieldStyle(CustomTextFieldStyle())
                    }
                    .padding()
                    
                    // Sign Up Button
                    Button(action: { signUp() }) {
                        Text("Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(Color.primaryButton)
                            .cornerRadius(6)
                    }
                    .padding()
                    .disabled(!isFormValid)
                    //.opacity(isFormValid ? 1.0 : 0.6)
                    
                    // Forgot password link
                    NavigationLink(destination: SignUpView()) {
                        Text("Forget password?")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.bottom)
                    
                    // Already have account link
                    HStack {
                        Text("Don't have an account?")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        NavigationLink(destination: SignUpView()) {
                            Text("SIGN UP")
                            .font(.caption)
                            .foregroundColor(.blue)
                        }
                    }
                    .padding(.bottom)
                }
                .cornerRadius(16)
                .padding()
                Spacer()
                Spacer()
            }
            .navigationBarHidden(true)
            .background(.appPrimary)
        }
    }
    
    // Form validation
    private var isFormValid: Bool {
        !email.isEmpty &&
        !password.isEmpty &&
        email.contains("@")
    }
    
    private func signUp() {
        // Implement your sign up logic here
        print("Signing up with email: \(email)")
    }
}

#Preview {
    LoginView()
}
