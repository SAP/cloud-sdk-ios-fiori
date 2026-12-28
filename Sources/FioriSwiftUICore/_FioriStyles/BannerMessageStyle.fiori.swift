import FioriThemeManager
import Foundation
import SwiftUI

/// Banner multi message type
public enum BannerMultiMessageType: Int {
    // Use this variant when neutral information is provided. Default. Message.
    case neutral
    // Use this variant when informative message is provided. For example, the status of a user action.
    case informative
    // Use this variant for AI notice message.
    case aiNotice
    // Use this variant when a positive message is provided. For example, a confirmation for a successful user action.
    case positive
    // Use this variant when a critical message is provided. For example, an alert.
    case critical
    // Use this variant when a negative message is provided. For example, an error.
    case negative
    // Use this variant when to provide contextual information. For example, the offline status of the application.
    case offline
}

/// Base Layout style
public struct BannerMessageBaseStyle: BannerMessageStyle {
    @Environment(\.bannerMessageBackgroundColor) var bannerMessageBackgroundColor
    
    let closeActionWidth: CGFloat = 44.0
    
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        VStack(spacing: 0) {
            configuration.topDivider.frame(height: 4)
            ZStack(alignment: .trailing, content: {
                HStack(alignment: .firstTextBaseline, spacing: 6, content: {
                    switch configuration.alignment {
                    case .leading:
                        configuration.icon
                        configuration.title
                            .padding([.top, .bottom], 13)
                        Spacer()
                    case .center:
                        Spacer()
                        configuration.icon
                        configuration.title
                            .padding([.top, .bottom], 13)
                        Spacer()
                    default:
                        Spacer()
                        configuration.icon
                        configuration.title
                            .padding([.top, .bottom], 13)
                    }
                })
                .padding(.leading, self.getLeadingPadding(configuration: configuration))
                .padding(.trailing, self.getTrailingPadding(configuration: configuration))
                .onTapGesture {
                    configuration.bannerTapAction?()
                }
                if configuration.messageType != .aiNotice, !configuration.hidesCloseAction {
                    configuration.closeAction
                        .frame(width: self.closeActionWidth)
                        .frame(minHeight: 30)
                        .contentShape(Rectangle())
                }
            })
            .frame(minHeight: 39)
            .frame(maxWidth: .infinity)
            
            if !configuration.hideSeparator {
                Color.preferredColor(.separator).frame(height: 0.33)
            }
        }
        .drawingGroup()
        .background(self.bannerMessageBackgroundColor ?? Color.preferredColor(.tertiaryBackground))
    }
    
    func getLeadingPadding(configuration: BannerMessageConfiguration) -> CGFloat {
        if configuration.alignment == .center {
            return configuration.messageType == .aiNotice ? 0 : (configuration.hidesCloseAction ? 16 : self.closeActionWidth)
        } else {
            return 16
        }
    }
    
    func getTrailingPadding(configuration: BannerMessageConfiguration) -> CGFloat {
        if configuration.alignment == .center, configuration.messageType == .aiNotice {
            return 0
        } else {
            return configuration.hidesCloseAction ? 16 : self.closeActionWidth
        }
    }
}

struct BannerMessageNeutralStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .neutral))
            }
    }
}

struct BannerMessageOfflineStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .offline))
            }
    }
}

struct BannerMessageNegativeStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .negative))
            }
            .titleStyle(content: { c in
                c.title.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .negative))
            })
    }
}

struct BannerMessageCriticalStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .critical))
            }
            .titleStyle(content: { c in
                c.title.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .critical))
            })
    }
}

struct BannerMessagePositiveStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .positive))
            }
            .titleStyle(content: { c in
                c.title.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .positive))
            })
    }
}

struct BannerMessageInformativeStyle: BannerMessageStyle {
    public func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
        BannerMessage(configuration)
            .iconStyle { c in
                c.icon.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .informative))
            }
            .titleStyle(content: { c in
                c.title.foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: .informative))
            })
    }
}

// Default fiori styles
extension BannerMessageFioriStyle {
    static func titleForegroundColor(type: BannerMultiMessageType) -> Color {
        switch type {
        case .neutral, .aiNotice, .offline:
            Color.preferredColor(.neutralLabel)
        case .negative:
            Color.preferredColor(.negativeLabel)
        case .critical:
            Color.preferredColor(.criticalLabel)
        case .positive:
            Color.preferredColor(.positiveLabel)
        case .informative:
            Color.preferredColor(.informativeLabel)
        }
    }

    static func topDividerBackgroundColor(type: BannerMultiMessageType) -> Color {
        switch type {
        case .offline:
            .clear
        default:
            self.titleForegroundColor(type: type)
        }
    }
    
    struct ContentFioriStyle: BannerMessageStyle {
        func makeBody(_ configuration: BannerMessageConfiguration) -> some View {
            BannerMessage(configuration)
                .background(Color.preferredColor(.chromeSecondary))
        }
    }
    
    struct IconFioriStyle: IconStyle {
        let bannerMessageConfiguration: BannerMessageConfiguration
        
        func makeBody(_ configuration: IconConfiguration) -> some View {
            Icon(configuration)
                .foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: self.bannerMessageConfiguration.messageType))
        }
    }

    struct TitleFioriStyle: TitleStyle {
        let bannerMessageConfiguration: BannerMessageConfiguration
        
        func makeBody(_ configuration: TitleConfiguration) -> some View {
            Title(configuration)
                .foregroundStyle(BannerMessageFioriStyle.titleForegroundColor(type: self.bannerMessageConfiguration.messageType))
                .font(.fiori(forTextStyle: .footnote))
        }
    }
    
    struct CloseActionFioriStyle: CloseActionStyle {
        let bannerMessageConfiguration: BannerMessageConfiguration
    
        func makeBody(_ configuration: CloseActionConfiguration) -> some View {
            CloseAction(configuration)
        }
    }
    
    struct TopDividerFioriStyle: TopDividerStyle {
        let bannerMessageConfiguration: BannerMessageConfiguration
    
        func makeBody(_ configuration: TopDividerConfiguration) -> some View {
            TopDivider(configuration)
                .background(BannerMessageFioriStyle.topDividerBackgroundColor(type: self.bannerMessageConfiguration.messageType))
        }
    }
}

public extension View {
    /// Show banner message view at the top of target view or as a overlay above the view.
    /// - Parameters:
    ///   - isPresented: A binding to a Boolean value that determines whether to present the banner message.
    ///   - pushContentDown: A binding to a Boolean value that determines whether push the content down below the banner message.
    ///   - title: Attributed string for the title.
    ///   - bannerTapped: Action for banner tapped.
    ///   - alignment: A alignment for the icon and title.
    ///   - hidesCloseAction: Hides close action or not. Default is false.
    ///   - messageType: The type of message. Default is .negative.
    /// - Returns: A new `View` with banner message.
    func bannerMessageView(isPresented: Binding<Bool>,
                           pushContentDown: Binding<Bool> = .constant(false),
                           @ViewBuilder icon: () -> any View = { EmptyView() },
                           title: AttributedString,
                           bannerTapped: (() -> Void)? = nil,
                           alignment: HorizontalAlignment? = nil,
                           hidesCloseAction: Bool = false,
                           messageType: BannerMultiMessageType? = .negative) -> some View
    {
        self.modifier(BannerMessageModifier(icon: icon(),
                                            title: Text(title),
                                            titleString: String(title.characters),
                                            isPresented: isPresented,
                                            pushContentDown: pushContentDown,
                                            bannerTapped: bannerTapped,
                                            alignment: alignment ?? .center,
                                            hideSeparator: false,
                                            hidesCloseAction: hidesCloseAction,
                                            messageType: messageType ?? .negative,
                                            turnOnSectionHeader: true,
                                            showDetailLink: false,
                                            bannerMultiMessages: Binding<[BannerMessageListModel]>.constant([])))
    }
    
    /// Show banner message view at the top of target view or as a overlay above the view.
    /// - Parameters:
    ///   - isPresented: A binding to a Boolean value that determines whether to present the banner message.
    ///   - pushContentDown: A binding to a Boolean value that determines whether push the content down below the banner message.
    ///   - title: String for the title.
    ///   - bannerTapped: Action for banner tapped.
    ///   - alignment: A alignment for the icon and title.
    ///   - hidesCloseAction: Hides close action or not. Default is false.
    ///   - messageType: The type of message. Default is .negative.
    /// - Returns: A new `View` with banner message.
    func bannerMessageView(isPresented: Binding<Bool>,
                           pushContentDown: Binding<Bool> = .constant(false),
                           @ViewBuilder icon: () -> any View = { EmptyView() },
                           title: String,
                           bannerTapped: (() -> Void)? = nil,
                           alignment: HorizontalAlignment? = nil,
                           hidesCloseAction: Bool = false,
                           messageType: BannerMultiMessageType? = .negative) -> some View
    {
        self.modifier(BannerMessageModifier(icon: icon(),
                                            title: Text(title),
                                            titleString: title,
                                            isPresented: isPresented,
                                            pushContentDown: pushContentDown,
                                            bannerTapped: bannerTapped,
                                            alignment: alignment ?? .center,
                                            hideSeparator: false,
                                            hidesCloseAction: hidesCloseAction,
                                            messageType: messageType ?? .negative,
                                            turnOnSectionHeader: true,
                                            showDetailLink: false,
                                            bannerMultiMessages: Binding<[BannerMessageListModel]>.constant([])))
    }
    
    /// Show banner message view at the top of target view or as a overlay above the view.
    /// - Parameters:
    ///   - isPresented: A binding to a Boolean value that determines whether to present the banner message.
    ///   - pushContentDown: A binding to a Boolean value that determines whether push the content down below the banner message.
    ///   - title: A view for the title.
    ///   - bannerTapped: Action for banner tapped.
    ///   - icon: A view for the icon.
    ///   - alignment: A alignment for the icon and title.
    ///   - hidesCloseAction: Hides close action or not. Default is false.
    ///   - messageType: The type of message. Default is .negative.
    /// - Returns: A new `View` with banner message.
    func bannerMessageView(isPresented: Binding<Bool>,
                           pushContentDown: Binding<Bool> = .constant(false),
                           @ViewBuilder icon: () -> any View = { EmptyView() },
                           @ViewBuilder title: () -> any View,
                           bannerTapped: (() -> Void)? = nil,
                           alignment: HorizontalAlignment? = nil,
                           hidesCloseAction: Bool = false,
                           messageType: BannerMultiMessageType? = .negative) -> some View
    {
        self.modifier(BannerMessageModifier(icon: icon(),
                                            title: title(),
                                            isPresented: isPresented,
                                            pushContentDown: pushContentDown,
                                            bannerTapped: bannerTapped,
                                            alignment: alignment ?? .center,
                                            hideSeparator: false,
                                            hidesCloseAction: hidesCloseAction,
                                            messageType: messageType ?? .negative,
                                            turnOnSectionHeader: true,
                                            showDetailLink: false,
                                            bannerMultiMessages: Binding<[BannerMessageListModel]>.constant([])))
    }

    /// Show banner message view at the top of target view or as a overlay above the view. Click View Detail can pop up message detail sheet.
    /// - Parameters:
    ///   - isPresented: A binding to a Boolean value that determines whether to present the banner message.
    ///   - pushContentDown: A binding to a Boolean value that determines whether push the content down below the banner message.
    ///   - icon: A view for the icon.
    ///   - bannerTapped: Action for banner tapped.
    ///   - viewDetailAction: View the message detail callback, the parameter is message id, developer can use the id to scroll to the relative item
    ///   - alignment: A alignment for the icon and title.
    ///   - hideSeparator: Hide bottom separator or not.
    ///   - hidesCloseAction: Hides close action or not. Default is false.
    ///   - messageType: The type of message, default is .negative
    ///   - turnOnSectionHeader: Show message detail section header or not, default is true
    ///   - showDetailLink: Show view details link or not
    ///   - bannerMultiMessages: Multi message data array, [BannerMessageListModel]
    /// - Returns: A new `View` with banner message.
    func bannerMessageView(isPresented: Binding<Bool>,
                           pushContentDown: Binding<Bool> = .constant(false),
                           @ViewBuilder icon: () -> any View = { EmptyView() },
                           bannerTapped: (() -> Void)? = nil,
                           viewDetailAction: ((UUID) -> Void)? = nil,
                           alignment: HorizontalAlignment = .center,
                           hideSeparator: Bool = false,
                           hidesCloseAction: Bool = false,
                           messageType: BannerMultiMessageType? = .negative,
                           turnOnSectionHeader: Bool = true,
                           showDetailLink: Bool = false,
                           bannerMultiMessages: Binding<[BannerMessageListModel]> = Binding<[BannerMessageListModel]>.constant([])) -> some View
    {
        var finalMessageType = messageType
        
        if !bannerMultiMessages.isEmpty {
            /// .neutral has the lowest prio.nerity, finalMessageType will be figured out from bannerMultiMessages
            finalMessageType = .neutral
        }
        
        for bannerMessageListModel in bannerMultiMessages {
            for singleMessageModel in bannerMessageListModel.wrappedValue.items where singleMessageModel.messageType.rawValue > finalMessageType?.rawValue ?? 0 {
                finalMessageType = singleMessageModel.messageType
            }
        }
        return self.modifier(BannerMessageModifier(icon: icon(),
                                                   isPresented: isPresented,
                                                   pushContentDown: pushContentDown,
                                                   bannerTapped: bannerTapped,
                                                   viewDetailAction: viewDetailAction,
                                                   alignment: alignment,
                                                   hideSeparator: hideSeparator,
                                                   hidesCloseAction: hidesCloseAction,
                                                   messageType: finalMessageType ?? .negative,
                                                   turnOnSectionHeader: turnOnSectionHeader,
                                                   showDetailLink: showDetailLink,
                                                   bannerMultiMessages: bannerMultiMessages))
    }
}

struct BannerMessageModifier: ViewModifier {
    let icon: (any View)?
    var title: (any View)?
    var titleString: String?
    @Binding var isPresented: Bool
    @Binding var pushContentDown: Bool
    var bannerTapped: (() -> Void)?
    
    // View the message detail callback, the parameter is message id, developer can use the id to scroll to the relative item
    var viewDetailAction: ((UUID) -> Void)?
    
    var alignment: HorizontalAlignment
    var hideSeparator: Bool
    var messageType: BannerMultiMessageType
    var turnOnSectionHeader: Bool
    var showDetailLink: Bool
    var hidesCloseAction: Bool = false
    @State var offset: CGFloat = 0
    
    @Binding private var bannerMultiMessages: [BannerMessageListModel]
    
    @State private var showingMessageDetail: Bool = false
    @State private var isBannerVisible = false
    
    @Environment(\.isBannerMessagePersistent) var isBannerMessagePersistent
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    init(icon: (any View)? = nil, title: (any View)? = nil, titleString: String? = nil, isPresented: Binding<Bool>, pushContentDown: Binding<Bool>, bannerTapped: (() -> Void)? = nil, viewDetailAction: ((UUID) -> Void)? = nil, alignment: HorizontalAlignment, hideSeparator: Bool, hidesCloseAction: Bool = false, messageType: BannerMultiMessageType, turnOnSectionHeader: Bool, showDetailLink: Bool, bannerMultiMessages: Binding<[BannerMessageListModel]>) {
        self.icon = icon
        self.title = title
        self.titleString = titleString
        _isPresented = isPresented
        _pushContentDown = pushContentDown
        self.bannerTapped = bannerTapped
        self.viewDetailAction = viewDetailAction
        self.alignment = alignment
        self.hideSeparator = hideSeparator
        self.hidesCloseAction = hidesCloseAction
        self.messageType = messageType
        self.turnOnSectionHeader = turnOnSectionHeader
        self.showDetailLink = showDetailLink
        _bannerMultiMessages = bannerMultiMessages
    }
    
    func calculateMessageSummary() -> AttributedString {
        var calculateDict: [BannerMultiMessageType: Int] = [:]
        
        for BannerMessageListModel in self.bannerMultiMessages {
            for singleMessageModel in BannerMessageListModel.items {
                let key = singleMessageModel.messageType
                if let originValue = calculateDict[key] {
                    calculateDict[key] = originValue + 1
                } else {
                    calculateDict[key] = 1
                }
            }
        }
        var summary: [String] = []
        for (key, value) in calculateDict.sorted(by: { $0.key.rawValue > $1.key.rawValue }) {
            summary.append("\(value) \(self.messageDesc(type: key, count: value))")
        }
        
        if !summary.isEmpty {
            var result = ""
            for i in 0 ..< summary.count {
                if result == "" {
                    result = summary[i]
                } else {
                    result += ", \(summary[i])"
                }
            }
            result += ". "
            var attributedString = AttributedString(result)
            
            // show detail link to pop up multi message sheet
            if !self.showDetailLink {
                return attributedString
            }
            
            var viewDetail = AttributedString(NSLocalizedString("View Details", tableName: "FioriSwiftUICore", bundle: Bundle.accessor, comment: ""))
            viewDetail.foregroundColor = .preferredColor(.tintColor)
            viewDetail.link = URL(string: "ViewDetails")
            viewDetail.font = .fiori(forTextStyle: .footnote, weight: .semibold)
            attributedString.append(viewDetail)
            return attributedString
        } else {
            return AttributedString("")
        }
    }
    
    func messageDesc(type: BannerMultiMessageType, count: Int) -> String {
        var key = ""
        switch type {
        case .neutral:
            key = "message"
        case .informative:
            key = "information"
        case .positive:
            key = "confirmation"
        case .critical:
            key = "warning"
        case .negative:
            key = "error"
        case .aiNotice:
            key = "information"
        case .offline:
            key = "offline"
        }
        return NSLocalizedString(key + (count > 1 ? "s" : ""), tableName: "FioriSwiftUICore", bundle: Bundle.accessor, comment: "")
    }

    func postAccessibilityAnnouncementIfNeeded() {
        guard UIAccessibility.isVoiceOverRunning else { return }

        var messageText = self.titleString ?? ""
        if messageText.isEmpty, !self.bannerMultiMessages.isEmpty {
            let summaryAttr = self.calculateMessageSummary()
            messageText = String(summaryAttr.characters)
        }
        
        let typeDescription = self.messageDesc(type: self.messageType, count: 1)
        let announcement: String
        if !messageText.isEmpty {
            if messageText.localizedCaseInsensitiveContains(typeDescription) {
                announcement = messageText
            } else {
                announcement = "\(typeDescription.capitalized): \(messageText)"
            }
        } else {
            announcement = "\(typeDescription.capitalized)"
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            guard self.isPresented, UIAccessibility.isVoiceOverRunning else { return }
            UIAccessibility.post(notification: .announcement, argument: announcement)
            UIAccessibility.post(notification: .layoutChanged, argument: nil)
        }
    }
    
    @ViewBuilder var defaultIcon: some View {
        switch self.messageType {
        case .neutral, .informative, .positive, .offline:
            Image(fioriName: "fiori.hint")
        case .critical:
            Image(fioriName: "fiori.warning2")
        case .negative:
            Image(fioriName: "fiori.notification.3")
        case .aiNotice:
            Image(fioriName: "fiori.ai")
        }
    }
    
    @ViewBuilder var bannerMessage: some View {
        BannerMessage(icon: {
            (self.icon ?? self.defaultIcon).typeErased
        }, title: {
            if let title = self.title {
                AnyView(title)
            } else {
                Text(self.calculateMessageSummary())
                    .environment(\.openURL, OpenURLAction(handler: { url in
                        if url.absoluteString == "ViewDetails" {
                            self.showingMessageDetail = true
                            
                            if self.horizontalSizeClass == .compact,
                               !self.isBannerMessagePersistent
                            {
                                self.isPresented = false
                            }
                        }
                        return .handled
                    }))
                    .frame(minWidth: (self.horizontalSizeClass != .compact && self.alignment != .center) ? 393 : nil, alignment: .leading)
                    .ifApply(self.horizontalSizeClass != .compact, content: {
                        $0.popover(isPresented: self.$showingMessageDetail) {
                            self.bannerMultiMessageSheet
                                .presentationDetents([.medium, .large])
                        }
                    })
                    .accessibilityAddTraits(.isLink)
            }
        }, closeAction: {
            FioriButton { state in
                if state == .normal {
                    withAnimation {
                        self.isPresented = false
                        self.focusState = true
                    }
                }
            } label: { _ in
                Image(fioriName: "fiori.decline")
            }
        }, bannerTapAction: self.bannerTapped, alignment: self.alignment, hideSeparator: self.hideSeparator, hidesCloseAction: self.hidesCloseAction, messageType: self.messageType, showDetailLink: self.showDetailLink)
            .sizeReader { size in
                if abs(self.offset + size.height) > 0.1, !self.showingMessageDetail {
                    self.offset = -size.height
                }
            }
            .onAppear {
                self.focusState = false
            }
    }
    
    func body(content: Content) -> some View {
        if self.pushContentDown {
            // If pushContentDown is true, we use a VStack for an IN-LINE layout.
            // This places the banner in the normal view hierarchy and will not block taps.
            VStack(spacing: 0) {
                if self.isPresented {
                    self.bannerMessage
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
                content
                    .ifApply(self.horizontalSizeClass == .compact, content: {
                        $0.popover(isPresented: self.$showingMessageDetail) {
                            self.bannerMultiMessageSheet
                                .presentationDetents([.medium, .large])
                        }
                    })
            }
            .focused(self.$focusState)
            .animation(.easeInOut, value: self.isPresented)
            .onChange(of: self.isPresented) { _, newValue in
                if newValue {
                    self.postAccessibilityAnnouncementIfNeeded()
                }
            }
            .onAppear {
                if self.isPresented {
                    self.postAccessibilityAnnouncementIfNeeded()
                }
            }
        } else {
            // If pushContentDown is false, we use the OVERLAY layout.
            VStack(spacing: 0) {
                if self.isBannerVisible {
                    Color.clear.frame(height: 1)
                }
                content
            }
            .overlay(alignment: .top) {
                if self.isPresented {
                    self.bannerMessage
                        .transition(.opacity)
                }
            }
            .animation(.easeInOut, value: self.isPresented)
            .ifApply(self.horizontalSizeClass == .compact, content: {
                $0.popover(isPresented: self.$showingMessageDetail) {
                    self.bannerMultiMessageSheet
                        .presentationDetents([.medium, .large])
                }
            })
            .focused(self.$focusState)
            .onChange(of: self.isPresented) { _, newValue in
                if newValue {
                    self.isBannerVisible = true
                    self.postAccessibilityAnnouncementIfNeeded()
                } else {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) {
                        if !self.isPresented {
                            self.isBannerVisible = false
                        }
                    }
                }
            }
            .onAppear {
                self.isBannerVisible = self.isPresented
                if self.isPresented {
                    self.postAccessibilityAnnouncementIfNeeded()
                }
            }
        }
    }
    
    @FocusState var focusState: Bool
    
    @ViewBuilder var bannerMultiMessageSheet: some View {
        BannerMultiMessageSheet(title: {
            EmptyView()
        }, dismissAction: {
            self.showingMessageDetail = false
        }, removeAction: { _, _ in
            if self.bannerMultiMessages.isEmpty {
                self.isPresented = false
            }
        }, viewDetailAction: self.viewDetailAction, turnOnSectionHeader: self.turnOnSectionHeader, bannerMultiMessages: self.$bannerMultiMessages)
    }
}
