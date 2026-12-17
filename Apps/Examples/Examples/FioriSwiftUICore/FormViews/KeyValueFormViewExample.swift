import FioriSwiftUICore
import SwiftUI

struct KeyValueFormViewExample: View {
    @State var isPresented: Bool = false
    var key1: AttributedString {
        let aString = AttributedString("Key 1")
        return aString
    }

    var key1Long: AttributedString {
        let aString = AttributedString("Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 Long Key 1 ")
        return aString
    }

    @State var valueText1: String = "This is default text for one line"

    var key2: AttributedString {
        let aString = AttributedString("Key 2")
        return aString
    }

    @State var valueText2: String = "This is a test"

    var key3: AttributedString {
        let aString = AttributedString("Key 3")
        return aString
    }

    @State var valueText3: String = ""
    let minHeight: CGFloat = 50
    let maxHeight: CGFloat = 200

    @State var disabledText = "This is Disabled text."
    @State var readOnlyText = "This is Read-Only text."

    let errorMessage = AttributedString("Error Message")
    let hintText = AttributedString("Hint Text")
    
    @State var showsHintText = false
    @State var showsErrorMessage = false
    @State var showsCharCount = false
    @State var allowsBeyondLimit = false
    @State var hidesReadonlyHint = false
    @State var isRequired = false
    @State var showList = true
    @State var isLoading: Bool = false
    @State var showAINotice = false
    @FocusState private var isFocused: Bool
    @State private var isEditing: Bool = false
    
    var body: some View {
        VStack {
            if !self.showList {
                KeyValueFormView(title: "KeyValueFormView", text: self.isLoading ? self.$valueText3 : self.$valueText1, placeholder: "KeyValueFormView", errorMessage: "", hintText: self.getHintText(), isCharCountEnabled: self.showsCharCount, allowsBeyondLimit: self.allowsBeyondLimit, isRequired: self.isRequired)
                    .padding(.horizontal, 10)
            } else {
                Text("KeyValueFormViewExample")
                List {
                    Text("Default KeyValueForm")
                    KeyValueFormView(title: self.key1, text: self.isLoading ? self.$valueText3 : self.$valueText1, placeholder: "KeyValueFormView", errorMessage: self.getErrorMessage(), maxTextLength: self.getMaxTextLength(), hintText: self.getHintText(), isCharCountEnabled: self.showsCharCount, allowsBeyondLimit: self.allowsBeyondLimit, isRequired: self.isRequired)
                        .environment(\.isAccessibilityCombined, false)
                        // Pass through the editor's focus so this view can host its own keyboard
                        // toolbar. The multi-line editor's Return key inserts a newline, so a Done
                        // button is the way to dismiss the keyboard.
                        .keyValueFormViewFocused(self.$isEditing)
                        .toolbar {
                            #if !os(visionOS)
                                ToolbarItemGroup(placement: .keyboard) {
                                    if self.isEditing {
                                        Button {
                                            self.isEditing = false
                                        } label: {
                                            Text("Done")
                                        }
                                        Spacer()
                                    }
                                }
                            #endif
                        }
                    
                    Text("Existing Text")
                        .italic()
                    KeyValueFormView(title: self.key2, text: self.isLoading ? self.$valueText3 : self.$valueText2, placeholder: "KeyValueFormView", errorMessage: self.getErrorMessage(), maxTextLength: self.getMaxTextLength(), hintText: self.getHintText(), isCharCountEnabled: self.showsCharCount, allowsBeyondLimit: self.allowsBeyondLimit, isRequired: self.isRequired)
                        .aiNoticeView(isPresented: self.$showAINotice, icon: Image(fioriName: "fiori.ai"), description: "Created with AI. ", actionLabel: "Learn More", viewMoreAction: self.openURL)

                    Text("minHeight 50, maxHeight 200")
                        .italic()
                    KeyValueFormView(title: self.key3, text: self.$valueText3, placeholder: "Please enter something", errorMessage: self.getErrorMessage(), minTextEditorHeight: 50, maxTextEditorHeight: 200, hintText: self.getHintText(), allowsBeyondLimit: self.allowsBeyondLimit, isRequired: self.isRequired)
                        .aiNoticeView(isPresented: self.$showAINotice, icon: Image(fioriName: "fiori.ai"), description: "AI Notice with icon, long long long long long long message. ", actionLabel: "View more link", viewMoreAction: self.openURL)
                    
                    Text("Disabled")
                    KeyValueFormView(title: "Disabled", text: self.isLoading ? self.$valueText3 : self.$disabledText, placeholder: "Disabled", controlState: .disabled, minTextEditorHeight: 50, maxTextEditorHeight: 200, isRequired: self.isRequired)
                    
                    Text("Read-Only")
                    KeyValueFormView(title: "Read-Only", text: self.isLoading ? self.$valueText3 : self.$readOnlyText, placeholder: "Read-Only", controlState: .readOnly, minTextEditorHeight: 50, maxTextLength: 200, hidesReadOnlyHint: self.hidesReadonlyHint, isRequired: self.isRequired)
                    
                    Text("Customized Border")
                        .italic()
                    KeyValueFormView(title: self.key2, text: self.isLoading ? self.$valueText3 : self.$valueText2, placeholder: "KeyValueFormView", errorMessage: self.getErrorMessage(), maxTextLength: self.getMaxTextLength(), hintText: self.getHintText(), isCharCountEnabled: self.showsCharCount, allowsBeyondLimit: self.allowsBeyondLimit, isRequired: self.isRequired)
                        .focused(self.$isFocused)
                        .tint(.purple)
                        .environment(\.isCustomizedBorder, true)
                        .placeholderTextEditorStyle { config in
                            PlaceholderTextEditor(config)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(self.isFocused ? .purple : .green, lineWidth: self.isFocused ? 3 : 1)
                                )
                        }
                    
                    Text("Skeleton Loading")
                    KeyValueFormView(title: "", text: self.$valueText3, placeholder: "Skeleton Loading")
                }
                #if !os(visionOS)
                .scrollDismissesKeyboard(.immediately)
                #endif
            }
        }
        .environment(\.isLoading, self.isLoading)
        .sheet(isPresented: self.$isPresented, content: {
            VStack {
                OptionToggle("Shows Hint Text", isOn: self.$showsHintText)
                OptionToggle("Shows Error Message", isOn: self.$showsErrorMessage)
                OptionToggle("Shows Char Count", isOn: self.$showsCharCount)
                OptionToggle("Allows Beyond Limit", isOn: self.$allowsBeyondLimit)
                OptionToggle("Hides Read-Only Hint", isOn: self.$hidesReadonlyHint)
                OptionToggle("Mandatory Field", isOn: self.$isRequired)
                OptionToggle("Show on List", isOn: self.$showList)
                OptionToggle("AI Notice", isOn: self.$showAINotice)
                OptionToggle("Show SkeletonLoading", isOn: self.$isLoading)
                Button("Dismiss Keyboard") {
                    hideKeyboard()
                }
            }
            .padding()
            .presentationDetents([.medium])
        })
        .toolbar(content: {
            FioriButton(title: "Options") { _ in
                self.isPresented = true
            }
        })
    }

    func getHintText() -> AttributedString? {
        self.showsHintText ? self.hintText : nil
    }

    func getErrorMessage() -> AttributedString? {
        self.showsErrorMessage ? self.errorMessage : nil
    }

    func getMaxTextLength() -> Int? {
        self.showsCharCount ? 20 : nil
    }

    func getCharCountEnabled() -> Bool? {
        self.showsCharCount ? true : nil
    }

    func openURL() {
        #if canImport(UIKit)
            guard let url = URL(string: "https://sap.com") else { return }
            UIApplication.shared.open(url)
        #endif
    }
}

#if canImport(UIKit)
    extension View {
        func hideKeyboard() {
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
        }
    }
#endif

private struct OptionToggle: View {
    let title: String
    @Binding var isOn: Bool

    init(_ title: String, isOn: Binding<Bool>) {
        self.title = title
        self._isOn = isOn
    }

    var body: some View {
        Toggle(self.title, isOn: self.$isOn)
            .padding(.horizontal, 16)
    }
}

// #Preview {
//    KeyValueFormViewExample()
// }
