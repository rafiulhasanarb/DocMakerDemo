//
//  AddChildrenInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/23/25.
//

import SwiftUI

struct AddChildrenInfoView: View {
    
    @State private var childFullName = ""
    @State private var dateOfBirth = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Child Full Name")
                TextField("Enter child full name...", text: $childFullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Date of birth")
                TextField("Enter date of birth...", text: $dateOfBirth)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Child 2")
                TextField("Enter child 2...", text: $childFullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Date of birth")
                TextField("Enter date of birth...", text: $dateOfBirth)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Child 3")
                TextField("Enter child 3...", text: $childFullName)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                
                Text("Date of birth")
                TextField("Enter date of birth...", text: $dateOfBirth)
                    .textFieldStyle(CustomTextFieldStyle())
                    .autocapitalization(.none)
                    .padding(.bottom)
                                
                Button(action: {
                    
                }) {
                    Text("Create Child")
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
                    Text("+ Delete Child Info")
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
    AddChildrenInfoView()
}
