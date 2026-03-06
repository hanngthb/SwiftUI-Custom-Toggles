import SwiftUI

struct GlassStyle: View {
    @State private var isToggle = false
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.gray)
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.bouncy) {
                onToggle()
            }
        } label: {
            Circle()
                .fill(.clear)
                .frame(height: 25)
                .background(
                    Circle()
                        .fill(isToggle ? LinearGradient(colors: [Color.gray], startPoint: .top, endPoint: .bottom) : LinearGradient(colors: [Color.white, Color.pink.opacity(0.2), Color.purple.opacity(0.8)], startPoint: .top, endPoint: .bottom))
                        .blur(radius: isToggle ? 0 : 4)
                        .offset(y: isToggle ? 0 : 10)
                        .clipShape(Circle())
                        .overlay {
                            Circle()
                                .stroke(lineWidth: 1)
                                .fill(LinearGradient(colors: [Color.white, .black.opacity(0.2)], startPoint: .top, endPoint: .bottom))
                        }
                )
                .frame(maxWidth: .infinity, alignment: isOn ? .trailing : .leading)
                .shadow(radius: 3, x: 0, y: 2)
                .padding(.horizontal, 2)
        }
        .frame(width: 60, height: 30)
        .background(
            RoundedRectangle(cornerRadius: 60)
                .fill(isOn ? .green : .white)
        )
        .buttonStyle(.plain)
    }
}

#Preview {
    GlassStyle()
}
