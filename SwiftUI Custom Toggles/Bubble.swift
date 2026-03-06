import SwiftUI

struct Bubble: View {
    @State private var isToggle = false
    @State private var scale = 1.0
    @State private var offsetX = -15.0
    @State private var offsetY = 0.0
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(isToggle ? .green : .gray)
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.bouncy(duration: 1.8)) {
                scale += 10.5
                
                if isToggle {
                    offsetX = -15
                    offsetY = 22.0
                } else {
                    offsetX = 15
                    offsetY = -22.0
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    scale = 1.0
                    offsetY = 0
                }
                
                onToggle()
            }
        } label: {
            ZStack {
                RoundedRectangle(cornerRadius: 60)
                    .fill(.white)
                    .rotation3DEffect(isToggle ? .degrees(360) : .degrees(0), axis: (x: 0, y: 0, z: 1))
                    .frame(width: 60, height: 30)
                
                Circle()
                    .fill(isOn ? .green : .gray)
                    .frame(width: 15)
                    .offset(x: offsetX, y: offsetY)
                    .scaleEffect(scale)
            }
        }
        .frame(width: 60, height: 60)
        .buttonStyle(.plain)
    }
}

#Preview {
    Bubble()
}
