import SwiftUI

struct Typography {
    static func header(_ text: String) -> Text {
        Text(text)
            .font(.largeTitle)
            .fontWeight(.bold)
            .foregroundColor(.white)
    }
    
    static func title(_ text: String) -> Text {
        Text(text)
            .font(.title2)
            .fontWeight(.semibold)
            .foregroundColor(.white)
    }
    
    static func body(_ text: String) -> Text {
        Text(text)
            .font(.body)
            .foregroundColor(.gray)
    }
}
