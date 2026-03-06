import SwiftUI

struct OnOff: View {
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
            ZStack {
                Image(systemName: isOn ? "sun.max" : "moon")
                    .foregroundStyle(.white)
                    .offset(x: toggleOffset)
                    .rotationEffect(rotation ? .degrees(360) : .degrees(0))
                
                Circle()
                    .fill(.white)
                    .frame(height: 20)
                    .shadow(radius: 2)
                    .frame(maxWidth: .infinity, alignment: isToggle ? .leading : .trailing)
                    .padding(.horizontal, 3)
                    .animation(.bouncy, value: isToggle)
            }
        }
        .frame(width: 60, height: 30)
        .background {
            RoundedRectangle(cornerRadius: 60)
                .fill(isToggle ? .blue : .gray)
        }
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
    OnOff()
}
