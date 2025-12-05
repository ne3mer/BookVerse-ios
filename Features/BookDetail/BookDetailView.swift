import SwiftUI

struct BookDetailView: View {
    let summary: Summary
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Color.Theme.background
                .ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    HStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.gray.opacity(0.3))
                            .frame(width: 80, height: 120)
                            .overlay(Text("Cover").foregroundColor(.white))
                        
                        VStack(alignment: .leading) {
                            Text(summary.book.title)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            Text(summary.book.author)
                                .font(.headline)
                                .foregroundColor(.gray)
                            
                            HStack {
                                ForEach(summary.book.genres, id: \.self) { genre in
                                    Text(genre)
                                        .font(.caption)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.Theme.accentMagenta.opacity(0.2))
                                        .cornerRadius(10)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
                    .padding()
                    
                    Divider().background(Color.gray)
                    
                    // TL;DR
                    VStack(alignment: .leading, spacing: 10) {
                        Text("TL;DR")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Color.Theme.accentCyan)
                        Text(summary.tldr)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.Theme.glassBackground)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    // Key Ideas
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Key Ideas")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(Color.Theme.accentPink)
                        
                        ForEach(summary.keyIdeas, id: \.self) { idea in
                            HStack(alignment: .top) {
                                Image(systemName: "star.fill")
                                    .foregroundColor(.yellow)
                                    .font(.caption)
                                    .padding(.top, 4)
                                Text(idea)
                                    .foregroundColor(.white)
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    .padding(.horizontal)
                    
                    // Deep Dive
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Deep Dive")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(Color.Theme.accentMagenta)
                            Spacer()
                            Text("☠ Spoilers")
                                .font(.caption)
                                .foregroundColor(.red)
                                .padding(4)
                                .background(Color.red.opacity(0.2))
                                .cornerRadius(4)
                        }
                        
                        Text(summary.deepDive)
                            .foregroundColor(.white.opacity(0.9))
                            .padding()
                            .background(Color.Theme.glassBackground)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 50)
                }
            }
        }
    }
}
