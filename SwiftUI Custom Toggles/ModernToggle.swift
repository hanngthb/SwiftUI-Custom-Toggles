import SwiftUI

struct ModernToggle: View {
    @State private var isToggle = false
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background {
            ZStack {
                if isToggle {
                    Color.gray.ignoresSafeArea()
                } else {
                    Color.black.ignoresSafeArea()
                }
                
                Circle()
                    .fill(.white.opacity(0.1))
                    .blur(radius: 80)
                    .offset(y: -60)
                    .opacity(isToggle ? 0 : 1)
            }
        }
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.smooth) {
                onToggle()
            }
        } label: {
            HStack {
                Image(systemName: "moon")
                    .foregroundStyle(.white)
                    .frame(width: 60, height: 40)
            }
        }
        .frame(width: 60, height: 40)
        .background(
            RoundedRectangle(cornerRadius: 60)
                .fill(isOn ? AngularGradient(colors: [Color.gray, .white.opacity(0.3)], center: .center) : AngularGradient(colors: [Color.black, .white.opacity(0.1)], center: .center))
                .shadow(radius: 3, x: 0, y: 2)
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 60)
                        .stroke(lineWidth: isToggle ? 1 : 4)
                        .fill(isToggle ? LinearGradient(colors: [Color.black, .white], startPoint: .bottom, endPoint: .top) : LinearGradient(colors: [Color.black], startPoint: .bottom, endPoint: .top))
                })
        )
        .overlay(content: {
            RoundedRectangle(cornerRadius: 60)
                .stroke(lineWidth: 1)
                .fill(LinearGradient(colors: [Color.white, .clear], startPoint: .bottom, endPoint: .top))
                .blur(radius: 1)
        })
        .shadow(radius: isToggle ? 10 : 0, x: isToggle ? -10 : 0, y: isToggle ? 30 : 0)
        .buttonStyle(.plain)
    }
}

#Preview {
    ModernToggle()
}
