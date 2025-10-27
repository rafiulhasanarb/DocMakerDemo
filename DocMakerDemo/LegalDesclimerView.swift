//
//  LegalDesclimerView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct LegalDesclimerView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                Spacer()
                
                Text("Legal Desclimer")
                    .font(Font.largeTitle.bold())
                    .padding(.bottom)
                
                Text("Start Disclimer")
                Spacer()
                Text("End Disclimer")
                
                NavigationLink(destination: ChildListView()) {
                    Text("+ ACCEPT AND GENERATE DOCS")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.appPrimary)
                        .cornerRadius(4)
                }
                .frame(maxWidth: .infinity)
                
                NavigationLink(destination: ChildListView()) {
                    Text("+ DECLINE AND GO BACK")
                        .font(.subheadline)
                        .fontWeight(.medium)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 40)
                        .background(Color.appPrimary)
                        .cornerRadius(4)
                }
                .frame(maxWidth: .infinity)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    LegalDesclimerView()
}
