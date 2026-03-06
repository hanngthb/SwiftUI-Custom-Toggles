import SwiftUI

struct Plain: View {
    @State private var isToggle = false
    
    var body: some View {
        VStack {
            customToggle(isOn: isToggle) {
                isToggle.toggle()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(isToggle ? .white : .gray)
    }
    
    func customToggle(isOn: Bool, onToggle: @escaping () -> Void) -> some View {
        Button {
            withAnimation(.smooth(duration: 0.6)) {
                onToggle()
            }
        } label: {
            HStack {
                Text("DARK")
                    .foregroundStyle(isToggle ? .gray : .white)
                    .font(.system(.subheadline))
                
                RoundedRectangle(cornerRadius: 60)
                    .fill(isToggle ? .gray : .white)
                    .frame(width: 60, height: 30)
                    .overlay {
                        ZStack {
                            if !isToggle {
                                Circle()
                                    .fill(.gray)
                                    .frame(height: 20)
                                    .offset(x: -15)
                            }
                            
                            Circle()
                                .fill(.white)
                                .frame(height: 20)
                                .offset(x: isToggle ? 15 : -5)
                        }                      }
            }
            
            Text("LIGHT")
                .foregroundStyle(isToggle ? .gray : .white)
                .font(.system(.subheadline))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    Plain()
}
