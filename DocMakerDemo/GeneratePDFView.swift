//
//  GeneratePDFView.swift
//  DocMakerDemo
//
//  Created by Rafiul Hasan on 10/24/25.
//

import SwiftUI

struct GeneratePDFView: View {
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                Text("Generate Docs step and process display tips show up.")
                    .font(.subheadline)
                    .foregroundColor(.black)
                    .padding(.top)
                
                Spacer()
                
                Text("Documents Have Been Generated")
                    .font(.subheadline)
                    .foregroundColor(.black)
                    .padding(.bottom)
                
                NavigationLink(destination: ChildListView()) {
                    Text("+ REVIEW DOCUMENTS")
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
    GeneratePDFView()
}
