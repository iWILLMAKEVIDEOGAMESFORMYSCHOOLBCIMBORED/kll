import SwiftUI

struct SendView: View {
    @ObservedObject var account: AccountModel
    @Binding var isPresented: Bool

    @State private var amount = ""
    @State private var recipient = ""
    @State private var note = ""
    @State private var showConfirmation = false
    @State private var didSend = false

    var isDark: Bool { account.isDarkMode }
    var bg: Color { isDark ? .black : .white }
    var textP: Color { isDark ? .white : .black }
    var textS: Color { isDark ? Color(hex: "8e8e93") : Color(hex: "6c6c70") }
    var fieldBg: Color { isDark ? Color(hex: "1c1c1e") : Color(hex: "f2f2f7") }

    var body: some View {
        ZStack {
            bg.ignoresSafeArea()

            VStack(spacing: 0) {
                // Nav
                HStack {
                    Button(action: { isPresented = false }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(textP)
                    }
                    Spacer()
                    Text("Send Money")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(textP)
                    Spacer()
                    Color.clear.frame(width: 28)
                }
                .padding(.horizontal, 20).padding(.top, 56).padding(.bottom, 30)

                if didSend {
                    // Success state
                    VStack(spacing: 20) {
                        Spacer()
                        Circle()
                            .fill(Color(hex: "00D632"))
                            .frame(width: 80, height: 80)
                            .overlay(Image(systemName: "checkmark").font(.system(size: 36, weight: .bold)).foregroundColor(.white))
                        Text("Sent!")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(textP)
                        Text("$\(amount) sent to \(recipient)")
                            .font(.system(size: 17))
                            .foregroundColor(textS)
                        Spacer()
                        Button(action: { isPresented = false }) {
                            Text("Done")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity).padding(.vertical, 18)
                                .background(Color(hex: "00D632")).cornerRadius(50)
                        }
                        .padding(.horizontal, 20).padding(.bottom, 40)
                    }
                } else {
                    ScrollView {
                        VStack(spacing: 20) {
                            // Amount
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Amount").font(.system(size: 13, weight: .medium)).foregroundColor(textS)
                                HStack {
                                    Text("$").font(.system(size: 32, weight: .bold)).foregroundColor(textP)
                                    TextField("0", text: $amount)
                                        .font(.system(size: 32, weight: .bold))
                                        .foregroundColor(textP)
                                        .keyboardType(.decimalPad)
                                }
                                .padding(.horizontal, 18).padding(.vertical, 16)
                                .background(fieldBg).cornerRadius(16)
                            }
                            .padding(.horizontal, 20)

                            // Recipient
                            VStack(alignment: .leading, spacing: 8) {
                                Text("To").font(.system(size: 13, weight: .medium)).foregroundColor(textS)
                                TextField("$cashtag, phone, or email", text: $recipient)
                                    .font(.system(size: 17))
                                    .foregroundColor(textP)
                                    .padding(.horizontal, 18).padding(.vertical, 16)
                                    .background(fieldBg).cornerRadius(16)
                            }
                            .padding(.horizontal, 20)

                            // Note
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Note").font(.system(size: 13, weight: .medium)).foregroundColor(textS)
                                TextField("What's it for?", text: $note)
                                    .font(.system(size: 17))
                                    .foregroundColor(textP)
                                    .padding(.horizontal, 18).padding(.vertical, 16)
                                    .background(fieldBg).cornerRadius(16)
                            }
                            .padding(.horizontal, 20)

                            // Recent contacts row
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Recents").font(.system(size: 15, weight: .semibold)).foregroundColor(textP)
                                    .padding(.horizontal, 20)
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 16) {
                                        ForEach([("A","Alice","$alice",Color(hex:"FF6B6B")),
                                                 ("J","Jake","$jake",Color(hex:"4ECDC4")),
                                                 ("M","Mia","$mia",Color(hex:"45B7D1")),
                                                 ("R","Ryan","$ryan",Color(hex:"96CEB4"))], id: \.1) { l,n,ct,c in
                                            Button(action: { recipient = ct }) {
                                                VStack(spacing: 6) {
                                                    Circle().fill(c).frame(width: 50, height: 50)
                                                        .overlay(Text(l).font(.system(size: 20, weight: .bold)).foregroundColor(.white))
                                                    Text(n).font(.system(size: 12)).foregroundColor(textP)
                                                    Text(ct).font(.system(size: 11)).foregroundColor(textS)
                                                }
                                            }
                                        }
                                    }
                                    .padding(.horizontal, 20)
                                }
                            }
                        }
                        .padding(.top, 4)
                    }

                    Spacer()

                    // Pay button
                    Button(action: {
                        guard !amount.isEmpty && !recipient.isEmpty else { return }
                        withAnimation(.spring()) { didSend = true }
                    }) {
                        Text("Pay")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity).padding(.vertical, 18)
                            .background(
                                (amount.isEmpty || recipient.isEmpty)
                                    ? Color(hex: "00D632").opacity(0.4)
                                    : Color(hex: "00D632")
                            )
                            .cornerRadius(50)
                    }
                    .disabled(amount.isEmpty || recipient.isEmpty)
                    .padding(.horizontal, 20).padding(.bottom, 40)
                }
            }
        }
    }
}
