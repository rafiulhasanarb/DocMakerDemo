//
//  ReviewInfoView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct ReviewInfoView: View {
    
    @State private var fullName = ""
    @State private var address = ""
    @State private var email = ""
    @State private var phoneNumber = ""
    
    @State private var spouseName = ""
    @State private var spouseEmail = ""
    @State private var spousePhoneNumber = ""
    
    @State private var trustee1FullName = ""
    @State private var trustee1Address = ""
    @State private var trustee1PhoneNumber = ""
    @State private var trustee1Email = ""
    
    @State private var trustee2FullName = ""
    @State private var trustee2Address = ""
    @State private var trustee2PhoneNumber = ""
    @State private var trustee2Email = ""
    
    @State private var trustee3FullName = ""
    @State private var trustee3Address = ""
    @State private var trustee3PhoneNumber = ""
    @State private var trustee3Email = ""
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                Text("Customer Name: \(fullName)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Address: \(address)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Email: \(email)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Phone: \(phoneNumber)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                
                Text("Spouse Name: \(spouseName)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Spouse Email: \(spouseEmail)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Spouse Phone: \(spousePhoneNumber)")
                    .font(.subheadline)
                    .padding(.bottom)
                
                Text("Trustee 1 Name: \(trustee1FullName)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 1 Address: \(trustee1Address)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 1 Email: \(trustee1Email)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 1 Phone: \(trustee1PhoneNumber)")
                    .font(.subheadline)
                    .padding(.bottom)
                
                Text("Trustee 2 Name: \(trustee2FullName)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 2 Address: \(trustee2Address)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 2 Email: \(trustee2Email)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 2 Phone: \(trustee2PhoneNumber)")
                    .font(.subheadline)
                    .padding(.bottom)
                
                Text("Trustee 3 Name: \(trustee3FullName)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 3 Address: \(trustee3Address)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 3 Email: \(trustee3Email)")
                    .font(.subheadline)
                    .padding(.bottom, 4)
                Text("Trustee 3 Phone: \(trustee3PhoneNumber)")
                    .font(.subheadline)
                    .padding(.bottom)
                
                NavigationLink(destination: ChildListView()) {
                    Text("+ LOCK INFO AND GENERATE DOCS")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.appPrimary)
                        .cornerRadius(4)
                }
                .frame(maxWidth: .infinity)
            }
            .padding()
        }
    }
}

#Preview {
    ReviewInfoView()
}
