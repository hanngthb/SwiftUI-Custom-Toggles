import SwiftUI

struct Simple: View {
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
            withAnimation(.bouncy) {
                onToggle()
            }
        } label: {
            HStack {
                Text(isOn ? "On" : "Off")
                    .foregroundStyle(.white)
                    .font(.system(.subheadline))
                    .padding(6)
                    .background(
                        Circle()
                            .fill(isOn ? .gray : .black)
                    )
                    .overlay {
                        Circle()
                            .stroke(lineWidth: 2)
                            .fill(isOn ? .green : .blue)
                            .shadow(radius: 3, x: 0, y: 2)
                    }
                    
                    .frame(maxWidth: .infinity, alignment: isOn ? .trailing : .leading)
            }
        }
        .frame(width: 58, height: 20)
        .background(
            RoundedRectangle(cornerRadius: 60)
                .fill(isOn ? .green : .blue)
                .shadow(radius: 3, x: 0, y: 2)
        )
        .buttonStyle(.plain)
    }
}

#Preview {
    Simple()
}
