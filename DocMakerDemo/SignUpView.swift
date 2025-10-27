//
//  SignUpView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct SignUpView: View {
    
    @State private var email = ""
    @State private var password = ""
    @State private var fullName = ""
    @State private var confirmPassword = ""
    @State private var isPasswordVisible = false
    @State private var isConfirmPasswordVisible = false
    
    var body: some View {
        NavigationStack {
            VStack {
                Spacer()
                // Header
                //VStack(spacing: 16) {
                    Text("Doc Maker")
                        .font(Font.largeTitle.bold())
                        .fontWeight(Font.Weight.bold)
                        .foregroundStyle(Color(.white))
                //}
                
                // Form Fields
                GroupBox {
                    Text("Sign Up")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundStyle(Color(.appPrimary))
                        .padding(.bottom)
                        .padding(.top)
                    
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
                        .padding(.bottom)
                        /*
                        // Confirm Password Field
                        Text("Confirm password")
                        ZStack(alignment: .trailing) {
                            if isConfirmPasswordVisible {
                                TextField("Confirm password...", text: $confirmPassword)
                            } else {
                                SecureField("Confirm password...", text: $confirmPassword)
                            }
                            
                            Button(action: {
                                isConfirmPasswordVisible.toggle()
                            }) {
                                Image(systemName: isConfirmPasswordVisible ? "eye.slash" : "eye")
                                    .foregroundColor(.gray)
                            }
                            .padding(.trailing, 16)
                        }
                        .textFieldStyle(CustomTextFieldStyle())
                        .padding(.bottom)
                        */
                        Text("Full Name")
                        TextField("Enter full name...", text: $fullName)
                            .textFieldStyle(CustomTextFieldStyle())
                            .autocapitalization(.none)
                            .padding(.bottom)
                    }
                    .padding(.horizontal)
                    
                    
                    // Sign Up Button
                    Button(action: { signUp() }) {
                        Text("SIGN UP")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 40)
                            .background(Color.primaryButton)
                            .cornerRadius(6)
                    }
                    .padding(.top)
                    .padding(.horizontal)
                    .disabled(!isFormValid)
                    //.opacity(isFormValid ? 1.0 : 0.6)
                    
                    // Already have account link
                    HStack {
                        Text("Already have an account?")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        NavigationLink(destination: LoginView()) {
                            Text("login")
                                .font(.caption)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding(.top)
                    .padding(.bottom)
                }
                .cornerRadius(16)
                .padding()
                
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
        !confirmPassword.isEmpty &&
        password == confirmPassword &&
        email.contains("@")
    }
    
    private func signUp() {
        // Implement your sign up logic here
        print("Signing up with email: \(email)")
    }
}

// Custom TextField Style
struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(8)
            .background(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(Color.gray.opacity(0.5), lineWidth: 1)
            )
    }
}

#Preview {
    SignUpView()
}
