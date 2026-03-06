import SwiftUI

struct SpinToggle: View {
    @State private var isToggle = false
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
        .padding()
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.spring) {
                onToggle()
            }
        } label: {
            Ball(fill: isToggle ? .blue : .gray)
                .offset(x: -15)
        }
        .frame(width: 60, height: 30)
        .background(
            RoundedRectangle(cornerRadius: 60)
                .fill(.gray)
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 60)
                        .stroke(lineWidth: 2)
                        .fill(LinearGradient(colors: [Color.white, .blue.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                })
        )
        .rotation3DEffect(isToggle ? .degrees(180) : .degrees(360), axis: (x: 0, y: 1, z: 0))
        .background {
            RoundedRectangle(cornerRadius: 60)
                .fill(.black)
                .frame(width: 70, height: 40)
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    SpinToggle()
}

struct Ball: View {
    var fill: Color
    
    var body: some View {
        VStack {
            Circle()
                .fill(.clear)
                .frame(width: 20)
                .background {
                    ZStack {
                        Circle()
                            .fill(fill)
                            .overlay {
                                Circle()
                                    .stroke(lineWidth: 6)
                                    .fill(LinearGradient(colors: [Color.white, .blue.opacity(0.3)], startPoint: .top, endPoint: .bottom))
                            }
                        Circle()
                            .fill(.white)
                            .blur(radius: 5)
                            .offset(y: -10)
                    }
                    .clipShape(Circle())
                }
                .overlay {
                    Circle()
                        .stroke(lineWidth: 3)
                        .fill(.black)
                }
        }
        .padding(.horizontal, 5)
        .shadow(radius: 3)
    }
}
