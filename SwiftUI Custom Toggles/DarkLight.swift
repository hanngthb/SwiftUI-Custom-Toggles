import SwiftUI
internal import Combine

struct DarkLight: View {
    @State private var isToggle = false
    @State private var offsetDown = 0.0
    @State private var opasity = 0.0
    @State private var offsetUp = 30.0
    @State private var toggleOffset = -15.0
    @State private var timer: Timer?
    @State private var rotation = false
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.snappy(duration: 0.3)) {
                offsetDown = 30.0
                offsetUp = 0.0
                onToggle()
                rotation = true
            }
            
            startCountdown()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                offsetDown = 0.0
                offsetUp = 0.0
                rotation = false
            }
        } label: {
            HStack {
                Text(isOn ? "☀" : "🌜")
                    .foregroundStyle(.white)
                    .offset(x: toggleOffset)
                    .rotationEffect(rotation ? .degrees(360) : .degrees(0))
            }
        }
        .frame(width: 60, height: 30)
        .background {
            ZStack {
                Color.yellow
                    .offset(y: offsetUp)
                Color.black
                    .offset(y: offsetDown)
                    .opacity(isOn ? opasity : 1)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 60))
        .buttonStyle(.plain)
    }
    
    func startCountdown() {
            timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
                
                if isToggle {
                    withAnimation(.linear) {
                        toggleOffset += 25
                    }
                } else {
                    withAnimation(.linear) {
                        toggleOffset -= 25
                    }
                }
               
                if isToggle {
                    if toggleOffset > -15 {
                        timer?.invalidate()
                    }
                } else {
                    if toggleOffset < 15 {
                        timer?.invalidate()
                    }
                }
            }
        }
}

#Preview {
    DarkLight()
}
