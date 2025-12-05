import SwiftUI

struct GalaxyView: View {
    @State private var summaries: [Summary] = MockDataService.shared.summaries
    @State private var selectedSummary: Summary?
    
    var body: some View {
        ZStack {
            // Background
            Color.Theme.background
                .ignoresSafeArea()
            
            // Stars
            GeometryReader { geometry in
                ZStack {
                    ForEach(summaries) { summary in
                        StarNodeView(summary: summary)
                            .position(
                                x: CGFloat.random(in: 50...geometry.size.width - 50),
                                y: CGFloat.random(in: 100...geometry.size.height - 100)
                            )
                            .onTapGesture {
                                selectedSummary = summary
                            }
                    }
                }
            }
            
            // Overlay UI
            VStack {
                Text("BookVerse")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Text("Every summary is a star.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                Spacer()
            }
            .padding(.top, 50)
        }
        .sheet(item: $selectedSummary) { summary in
            BookDetailView(summary: summary)
        }
    }
}

struct StarNodeView: View {
    let summary: Summary
    @State private var isAnimating = false
    
    var body: some View {
        VStack {
            Circle()
                .fill(Color.Theme.accentCyan)
                .frame(width: 20, height: 20)
                .shadow(color: Color.Theme.accentCyan, radius: 10, x: 0, y: 0)
                .scaleEffect(isAnimating ? 1.2 : 1.0)
                .opacity(isAnimating ? 1.0 : 0.7)
                .animation(
                    Animation.easeInOut(duration: Double.random(in: 1.5...3.0))
                        .repeatForever(autoreverses: true),
                    value: isAnimating
                )
            
            Text(summary.book.title)
                .font(.caption)
                .foregroundColor(.white)
                .opacity(0.8)
        }
        .onAppear {
            isAnimating = true
        }
    }
}
