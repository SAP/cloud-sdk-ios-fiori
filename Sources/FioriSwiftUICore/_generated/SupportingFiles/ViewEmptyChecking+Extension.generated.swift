// Generated using Sourcery 2.1.7 — https://github.com/krzysztofzablocki/Sourcery
// DO NOT EDIT
import Foundation
import SwiftUI

extension AINotice: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty
    }
}

extension AIUserFeedback: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            description.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty &&
            submitAction.isEmpty &&
            cancelAction.isEmpty &&
            errorView.isEmpty
    }
}

extension AccessoryIcon: _ViewEmptyChecking {
    public var isEmpty: Bool {
        accessoryIcon.isEmpty
    }
}

extension AccessoryView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension Action: _ViewEmptyChecking {
    public var isEmpty: Bool {
        action.isEmpty
    }
}

extension ActivationScreen: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            descriptionText.isEmpty &&
            footnote.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty &&
            illustratedMessage.isEmpty
    }
}

extension ActiveTrack: _ViewEmptyChecking {
    public var isEmpty: Bool {
        activeTrack.isEmpty
    }
}

extension ActivityItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            subtitle.isEmpty
    }
}

extension ActivityItems: _ViewEmptyChecking {
    public var isEmpty: Bool {
        activityItems.isEmpty
    }
}

extension AgreeAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        agreeAction.isEmpty
    }
}

extension AllEntriesSectionTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        allEntriesSectionTitle.isEmpty
    }
}

extension AllowAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        allowAction.isEmpty
    }
}

extension ApplyAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        applyAction.isEmpty
    }
}

extension AttachmentButtonImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        addButtonImage.isEmpty
    }
}

extension Attachment: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentTitle.isEmpty &&
            attachmentSubtitle.isEmpty &&
            attachmentFootnote.isEmpty
    }
}

extension AttachmentElement: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension AttachmentErrorTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentErrorTitle.isEmpty
    }
}

extension AttachmentFootnote: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentFootnote.isEmpty
    }
}

extension AttachmentGroup: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            operations.isEmpty
    }
}

extension AttachmentInProgress: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentInProgressTitle.isEmpty
    }
}

extension AttachmentInProgressTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentInProgressTitle.isEmpty
    }
}

extension AttachmentSubtitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentSubtitle.isEmpty
    }
}

extension AttachmentThumbnail: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension AttachmentTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentTitle.isEmpty
    }
}

extension AttachmentWithError: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attachmentErrorTitle.isEmpty
    }
}

extension Attribute: _ViewEmptyChecking {
    public var isEmpty: Bool {
        attribute.isEmpty
    }
}

extension AuthInput: _ViewEmptyChecking {
    public var isEmpty: Bool {
        authInput.isEmpty
    }
}

extension Authentication: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            authInput.isEmpty &&
            signInAction.isEmpty
    }
}

extension AvatarStack: _ViewEmptyChecking {
    public var isEmpty: Bool {
        avatars.isEmpty &&
            avatarsTitle.isEmpty
    }
}

extension Avatars: _ViewEmptyChecking {
    public var isEmpty: Bool {
        avatars.isEmpty
    }
}

extension AvatarsTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        avatarsTitle.isEmpty
    }
}

extension BackAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        backAction.isEmpty
    }
}

extension BannerMessage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty &&
            closeAction.isEmpty &&
            topDivider.isEmpty
    }
}

extension BannerMultiMessageSheet: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            closeAction.isEmpty
    }
}

extension BodyText: _ViewEmptyChecking {
    public var isEmpty: Bool {
        bodyText.isEmpty
    }
}

extension CalendarDayView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension CalendarMonthView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension CalendarView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension CalendarWeekView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension CancelAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        cancelAction.isEmpty
    }
}

extension CardBody: _ViewEmptyChecking {
    public var isEmpty: Bool {
        cardBody.isEmpty
    }
}

extension Card: _ViewEmptyChecking {
    public var isEmpty: Bool {
        mediaImage.isEmpty &&
            description.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            icons.isEmpty &&
            detailImage.isEmpty &&
            headerAction.isEmpty &&
            counter.isEmpty &&
            flexItem.isEmpty &&
            row1.isEmpty &&
            row2.isEmpty &&
            row3.isEmpty &&
            kpi.isEmpty &&
            kpiCaption.isEmpty &&
            cardBody.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty &&
            tertiaryAction.isEmpty &&
            overflowAction.isEmpty
    }
}

extension CardExtHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        row1.isEmpty &&
            row2.isEmpty &&
            row3.isEmpty &&
            kpi.isEmpty &&
            kpiCaption.isEmpty
    }
}

extension CardFooter: _ViewEmptyChecking {
    public var isEmpty: Bool {
        action.isEmpty &&
            secondaryAction.isEmpty &&
            tertiaryAction.isEmpty &&
            overflowAction.isEmpty
    }
}

extension CardHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        mediaImage.isEmpty &&
            description.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            icons.isEmpty &&
            detailImage.isEmpty &&
            headerAction.isEmpty &&
            counter.isEmpty &&
            flexItem.isEmpty &&
            row1.isEmpty &&
            row2.isEmpty &&
            row3.isEmpty &&
            kpi.isEmpty &&
            kpiCaption.isEmpty
    }
}

extension CardMainHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            icons.isEmpty &&
            detailImage.isEmpty &&
            headerAction.isEmpty &&
            counter.isEmpty &&
            flexItem.isEmpty
    }
}

extension CardMedia: _ViewEmptyChecking {
    public var isEmpty: Bool {
        mediaImage.isEmpty &&
            description.isEmpty
    }
}

extension Checkmark: _ViewEmptyChecking {
    public var isEmpty: Bool {
        checkmark.isEmpty
    }
}

extension CheckoutIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension ClearAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        clearAction.isEmpty
    }
}

extension CloseAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        closeAction.isEmpty
    }
}

extension ContactItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            description.isEmpty &&
            detailImage.isEmpty &&
            activityItems.isEmpty
    }
}

extension Counter: _ViewEmptyChecking {
    public var isEmpty: Bool {
        counter.isEmpty
    }
}

extension DateRangePicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty &&
            clearAction.isEmpty
    }
}

extension DateTimePicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty &&
            clearAction.isEmpty
    }
}

extension DecrementAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        decrementAction.isEmpty
    }
}

extension DemoView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            status.isEmpty &&
            action.isEmpty
    }
}

extension DenyAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        denyAction.isEmpty
    }
}

extension Description: _ViewEmptyChecking {
    public var isEmpty: Bool {
        description.isEmpty
    }
}

extension DescriptionText: _ViewEmptyChecking {
    public var isEmpty: Bool {
        descriptionText.isEmpty
    }
}

extension DeselectAllAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        deselectAllAction.isEmpty
    }
}

extension DetailContent: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailContent.isEmpty
    }
}

extension DetailImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty
    }
}

extension DimensionSegment: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty
    }
}

extension DimensionSelector: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension DisagreeAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        disagreeAction.isEmpty
    }
}

extension DoneAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        doneAction.isEmpty
    }
}

extension DownVoteAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        downVoteAction.isEmpty
    }
}

extension DurationPicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty
    }
}

extension EULAView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            bodyText.isEmpty &&
            agreeAction.isEmpty &&
            disagreeAction.isEmpty &&
            cancelAction.isEmpty
    }
}

extension FilledIcon: _ViewEmptyChecking {
    public var isEmpty: Bool {
        filledIcon.isEmpty
    }
}

extension FilterFeedbackBarButton: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty
    }
}

extension FilterFeedbackBar: _ViewEmptyChecking {
    public var isEmpty: Bool {
        items.isEmpty
    }
}

extension FilterFeedbackBarItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty &&
            accessoryIcon.isEmpty
    }
}

extension FilterFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            checkmarkImage.isEmpty
    }
}

extension FioriProgressView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        fioriProgressView.isEmpty
    }
}

extension FioriSlider: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty &&
            lowerThumb.isEmpty &&
            upperThumb.isEmpty &&
            activeTrack.isEmpty &&
            inactiveTrack.isEmpty &&
            icon.isEmpty &&
            description.isEmpty &&
            leadingAccessory.isEmpty &&
            trailingAccessory.isEmpty
    }
}

extension FioriWebViewContainer: _ViewEmptyChecking {
    public var isEmpty: Bool {
        cancelAction.isEmpty &&
            webContent.isEmpty
    }
}

extension FlexItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        flexItem.isEmpty
    }
}

extension Footnote: _ViewEmptyChecking {
    public var isEmpty: Bool {
        footnote.isEmpty
    }
}

extension FootnoteIcons: _ViewEmptyChecking {
    public var isEmpty: Bool {
        footnoteIcons.isEmpty
    }
}

extension FootnoteIconsText: _ViewEmptyChecking {
    public var isEmpty: Bool {
        footnoteIconsText.isEmpty
    }
}

extension FormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension GreetingText: _ViewEmptyChecking {
    public var isEmpty: Bool {
        greetingText.isEmpty
    }
}

extension HalfStarImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        halfStarImage.isEmpty
    }
}

extension HeaderAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        headerAction.isEmpty
    }
}

extension HeaderChart: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            trend.isEmpty &&
            trendImage.isEmpty &&
            kpi.isEmpty &&
            chart.isEmpty
    }
}

extension HelperText: _ViewEmptyChecking {
    public var isEmpty: Bool {
        helperText.isEmpty
    }
}

extension HierarchyIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            icon.isEmpty
    }
}

extension HierarchyItemView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            footnote.isEmpty &&
            icons.isEmpty &&
            detailImage.isEmpty &&
            status.isEmpty &&
            hierarchyIndicator.isEmpty
    }
}

extension HierarchyView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        header.isEmpty
    }
}

extension HierarchyViewHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            leadingAccessory.isEmpty &&
            trailingAccessory.isEmpty
    }
}

extension Icon: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty
    }
}

extension Icons: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icons.isEmpty
    }
}

extension IllustratedMessage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            description.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty
    }
}

extension InactiveTrack: _ViewEmptyChecking {
    public var isEmpty: Bool {
        inactiveTrack.isEmpty
    }
}

extension IncrementAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        incrementAction.isEmpty
    }
}

extension InfoView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            descriptionText.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty &&
            loadingIndicator.isEmpty
    }
}

extension InformationView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            description.isEmpty
    }
}

extension InnerCircle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        innerCircle.isEmpty
    }
}

extension JouleWelcomeScreen: _ViewEmptyChecking {
    public var isEmpty: Bool {
        mediaImage.isEmpty &&
            greetingText.isEmpty &&
            title.isEmpty &&
            footnote.isEmpty &&
            messageContent.isEmpty
    }
}

extension KPIContent: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kPIContent.isEmpty
    }
}

extension KPIHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        items.isEmpty &&
            bannerMessage.isEmpty
    }
}

extension KPIItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kpiCaption.isEmpty
    }
}

extension KPIProgressItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kPIContent.isEmpty &&
            kpiCaption.isEmpty &&
            footnote.isEmpty &&
            innerCircle.isEmpty &&
            outerCircle.isEmpty
    }
}

extension KPISubItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kPISubItemValue.isEmpty
    }
}

extension Key: _ViewEmptyChecking {
    public var isEmpty: Bool {
        key.isEmpty
    }
}

extension KeyValueFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            placeholder.isEmpty
    }
}

extension KeyValueItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        key.isEmpty &&
            value.isEmpty
    }
}

extension KpiCaption: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kpiCaption.isEmpty
    }
}

extension Kpi: _ViewEmptyChecking {
    public var isEmpty: Bool {
        kpi.isEmpty
    }
}

extension LabelItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty
    }
}

extension LeadingAccessory: _ViewEmptyChecking {
    public var isEmpty: Bool {
        leadingAccessory.isEmpty
    }
}

extension Line: _ViewEmptyChecking {
    public var isEmpty: Bool {
        line.isEmpty
    }
}

extension LinearProgressIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension LinearProgressIndicatorView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            description.isEmpty
    }
}

extension ListPickerContent: _ViewEmptyChecking {
    public var isEmpty: Bool {
        listPickerContent.isEmpty
    }
}

extension ListPickerDestination: _ViewEmptyChecking {
    public var isEmpty: Bool {
        cancelAction.isEmpty &&
            applyAction.isEmpty &&
            selectedEntriesSectionTitle.isEmpty &&
            selectAllAction.isEmpty &&
            deselectAllAction.isEmpty &&
            allEntriesSectionTitle.isEmpty &&
            listPickerContent.isEmpty &&
            prompt.isEmpty
    }
}

extension ListPickerItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            value.isEmpty &&
            description.isEmpty &&
            destination.isEmpty
    }
}

extension LoadingIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            fioriProgressView.isEmpty
    }
}

extension LowerThumb: _ViewEmptyChecking {
    public var isEmpty: Bool {
        lowerThumb.isEmpty
    }
}

extension MediaImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        mediaImage.isEmpty
    }
}

extension MenuSelection: _ViewEmptyChecking {
    public var isEmpty: Bool {
        action.isEmpty
    }
}

extension MenuSelectionItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty
    }
}

extension MessageContent: _ViewEmptyChecking {
    public var isEmpty: Bool {
        messageContent.isEmpty
    }
}

extension MoreActionOverflow: _ViewEmptyChecking {
    public var isEmpty: Bool {
        moreActionOverflow.isEmpty
    }
}

extension NextAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        nextAction.isEmpty
    }
}

extension Node: _ViewEmptyChecking {
    public var isEmpty: Bool {
        node.isEmpty
    }
}

extension NotNowAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        notNowAction.isEmpty
    }
}

extension NoteFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        placeholder.isEmpty
    }
}

extension NowIndicatorNode: _ViewEmptyChecking {
    public var isEmpty: Bool {
        nowIndicatorNode.isEmpty
    }
}

extension ObjectHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            tags.isEmpty &&
            bodyText.isEmpty &&
            footnote.isEmpty &&
            descriptionText.isEmpty &&
            status.isEmpty &&
            substatus.isEmpty &&
            detailImage.isEmpty &&
            detailContent.isEmpty
    }
}

extension ObjectItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            subtitle.isEmpty &&
            footnote.isEmpty &&
            description.isEmpty &&
            status.isEmpty &&
            substatus.isEmpty &&
            detailImage.isEmpty &&
            icons.isEmpty &&
            avatars.isEmpty &&
            footnoteIcons.isEmpty &&
            footnoteIconsText.isEmpty &&
            tags.isEmpty &&
            action.isEmpty &&
            objectItemButton.isEmpty
    }
}

extension OffStarImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        offStarImage.isEmpty
    }
}

extension OnStarImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        onStarImage.isEmpty
    }
}

extension OnboardingScanView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        scanConfirmationView.isEmpty
    }
}

extension OptionalTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        optionalTitle.isEmpty
    }
}

extension Options: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension OrderPicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        optionalTitle.isEmpty
    }
}

extension OuterCircle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        outerCircle.isEmpty
    }
}

extension OverflowAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        overflowAction.isEmpty
    }
}

extension Placeholder: _ViewEmptyChecking {
    public var isEmpty: Bool {
        placeholder.isEmpty
    }
}

extension PlaceholderTextEditor: _ViewEmptyChecking {
    public var isEmpty: Bool {
        placeholder.isEmpty
    }
}

extension PlaceholderTextField: _ViewEmptyChecking {
    public var isEmpty: Bool {
        placeholder.isEmpty
    }
}

extension ProcessingIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        optionalTitle.isEmpty
    }
}

extension ProfileHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            description.isEmpty &&
            detailContent.isEmpty
    }
}

extension ProgressIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension ProgressIndicatorProtocol: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension Prompt: _ViewEmptyChecking {
    public var isEmpty: Bool {
        prompt.isEmpty
    }
}

extension RangeSliderControl: _ViewEmptyChecking {
    public var isEmpty: Bool {
        lowerThumb.isEmpty &&
            upperThumb.isEmpty &&
            activeTrack.isEmpty &&
            inactiveTrack.isEmpty
    }
}

extension RatingControl: _ViewEmptyChecking {
    public var isEmpty: Bool {
        valueLabel.isEmpty &&
            onStarImage.isEmpty &&
            offStarImage.isEmpty &&
            halfStarImage.isEmpty &&
            reviewCountLabel.isEmpty
    }
}

extension RatingControlFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty &&
            onStarImage.isEmpty &&
            offStarImage.isEmpty &&
            halfStarImage.isEmpty &&
            reviewCountLabel.isEmpty &&
            subtitle.isEmpty
    }
}

extension RedoAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        redoAction.isEmpty
    }
}

extension ReenterSignatureAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        reenterSignatureAction.isEmpty
    }
}

extension ResetAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        resetAction.isEmpty
    }
}

extension ReviewCountLabel: _ViewEmptyChecking {
    public var isEmpty: Bool {
        reviewCountLabel.isEmpty
    }
}

extension Row1: _ViewEmptyChecking {
    public var isEmpty: Bool {
        row1.isEmpty
    }
}

extension Row2: _ViewEmptyChecking {
    public var isEmpty: Bool {
        row2.isEmpty
    }
}

extension Row3: _ViewEmptyChecking {
    public var isEmpty: Bool {
        row3.isEmpty
    }
}

extension SaveAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        saveAction.isEmpty
    }
}

extension SecondaryAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        secondaryAction.isEmpty
    }
}

extension SecondaryTimestamp: _ViewEmptyChecking {
    public var isEmpty: Bool {
        secondaryTimestamp.isEmpty
    }
}

extension SectionFooter: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            attribute.isEmpty
    }
}

extension SectionHeader: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            attribute.isEmpty
    }
}

extension SegmentedControlPicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension SelectAllAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        selectAllAction.isEmpty
    }
}

extension SelectedEntriesSectionTitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        selectedEntriesSectionTitle.isEmpty
    }
}

extension SideBar: _ViewEmptyChecking {
    public var isEmpty: Bool {
        footer.isEmpty &&
            editButton.isEmpty
    }
}

extension SideBarListItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            filledIcon.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            accessoryIcon.isEmpty
    }
}

extension SignInAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        signInAction.isEmpty
    }
}

extension SignatureCaptureView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            startSignatureAction.isEmpty &&
            reenterSignatureAction.isEmpty &&
            cancelAction.isEmpty &&
            clearAction.isEmpty &&
            saveAction.isEmpty &&
            xmark.isEmpty &&
            watermark.isEmpty
    }
}

extension SingleStep: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            node.isEmpty &&
            line.isEmpty &&
            substeps.isEmpty
    }
}

extension SortCriterion: _ViewEmptyChecking {
    public var isEmpty: Bool {
        checkmark.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty
    }
}

extension SortFilterView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            cancelAction.isEmpty &&
            applyAction.isEmpty &&
            resetAction.isEmpty
    }
}

extension StartSignatureAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        startSignatureAction.isEmpty
    }
}

extension StateLabel: _ViewEmptyChecking {
    public var isEmpty: Bool {
        stateLabel.isEmpty
    }
}

extension Status: _ViewEmptyChecking {
    public var isEmpty: Bool {
        status.isEmpty
    }
}

extension StepProgressIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            action.isEmpty &&
            cancelAction.isEmpty &&
            steps.isEmpty
    }
}

extension StepperField: _ViewEmptyChecking {
    public var isEmpty: Bool {
        decrementAction.isEmpty &&
            incrementAction.isEmpty
    }
}

extension StepperView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            decrementAction.isEmpty &&
            incrementAction.isEmpty &&
            icon.isEmpty &&
            description.isEmpty
    }
}

extension SubAttribute: _ViewEmptyChecking {
    public var isEmpty: Bool {
        subAttribute.isEmpty
    }
}

extension SubmitAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        submitAction.isEmpty
    }
}

extension Substatus: _ViewEmptyChecking {
    public var isEmpty: Bool {
        substatus.isEmpty
    }
}

extension Subtitle: _ViewEmptyChecking {
    public var isEmpty: Bool {
        subtitle.isEmpty
    }
}

extension Switch: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension SwitchView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            stateLabel.isEmpty &&
            icon.isEmpty &&
            description.isEmpty
    }
}

extension Tag: _ViewEmptyChecking {
    public var isEmpty: Bool {
        tag.isEmpty
    }
}

extension Tags: _ViewEmptyChecking {
    public var isEmpty: Bool {
        tags.isEmpty
    }
}

extension TertiaryAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        tertiaryAction.isEmpty
    }
}

extension TextFieldFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            placeholder.isEmpty
    }
}

extension TextInput: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension TextInputField: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension TextInputInfoView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            description.isEmpty &&
            counter.isEmpty
    }
}

extension TextView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        false
    }
}

extension Timeline: _ViewEmptyChecking {
    public var isEmpty: Bool {
        timestamp.isEmpty &&
            secondaryTimestamp.isEmpty &&
            timelineNode.isEmpty &&
            icon.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty &&
            attribute.isEmpty &&
            status.isEmpty &&
            substatus.isEmpty &&
            subAttribute.isEmpty
    }
}

extension TimelineMarker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        timestamp.isEmpty &&
            secondaryTimestamp.isEmpty &&
            timelineNode.isEmpty &&
            icon.isEmpty &&
            title.isEmpty
    }
}

extension TimelineNode: _ViewEmptyChecking {
    public var isEmpty: Bool {
        timelineNode.isEmpty
    }
}

extension TimelineNowIndicator: _ViewEmptyChecking {
    public var isEmpty: Bool {
        nowIndicatorNode.isEmpty
    }
}

extension TimelinePreview: _ViewEmptyChecking {
    public var isEmpty: Bool {
        optionalTitle.isEmpty &&
            action.isEmpty
    }
}

extension TimelinePreviewItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            icon.isEmpty &&
            timelineNode.isEmpty &&
            timestamp.isEmpty
    }
}

extension Timestamp: _ViewEmptyChecking {
    public var isEmpty: Bool {
        timestamp.isEmpty
    }
}

extension Title: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty
    }
}

extension TitleFormView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        placeholder.isEmpty
    }
}

extension ToastMessage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        icon.isEmpty &&
            title.isEmpty
    }
}

extension TopDivider: _ViewEmptyChecking {
    public var isEmpty: Bool {
        topDivider.isEmpty
    }
}

extension TrailingAccessory: _ViewEmptyChecking {
    public var isEmpty: Bool {
        trailingAccessory.isEmpty
    }
}

extension Trend: _ViewEmptyChecking {
    public var isEmpty: Bool {
        trend.isEmpty
    }
}

extension TrendImage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        trendImage.isEmpty
    }
}

extension UndoAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        undoAction.isEmpty
    }
}

extension UpVoteAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        upVoteAction.isEmpty
    }
}

extension UpperThumb: _ViewEmptyChecking {
    public var isEmpty: Bool {
        upperThumb.isEmpty
    }
}

extension UserConsentForm: _ViewEmptyChecking {
    public var isEmpty: Bool {
        nextAction.isEmpty &&
            cancelAction.isEmpty &&
            allowAction.isEmpty &&
            denyAction.isEmpty &&
            notNowAction.isEmpty &&
            userConsentPages.isEmpty
    }
}

extension UserConsentPage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            bodyText.isEmpty &&
            action.isEmpty
    }
}

extension UserConsentView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        userConsentForms.isEmpty
    }
}

extension Value: _ViewEmptyChecking {
    public var isEmpty: Bool {
        value.isEmpty
    }
}

extension ValueLabel: _ViewEmptyChecking {
    public var isEmpty: Bool {
        valueLabel.isEmpty
    }
}

extension ValuePicker: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            valueLabel.isEmpty
    }
}

extension Watermark: _ViewEmptyChecking {
    public var isEmpty: Bool {
        watermark.isEmpty
    }
}

extension WelcomeScreen: _ViewEmptyChecking {
    public var isEmpty: Bool {
        title.isEmpty &&
            description.isEmpty &&
            icon.isEmpty &&
            footnote.isEmpty &&
            action.isEmpty &&
            secondaryAction.isEmpty &&
            illustratedMessage.isEmpty &&
            headlineImage.isEmpty &&
            legalText.isEmpty &&
            footerText.isEmpty
    }
}

extension WhatsNewListItem: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            subtitle.isEmpty
    }
}

extension WhatsNewListView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        whatsNewListItems.isEmpty
    }
}

extension WhatsNewPage: _ViewEmptyChecking {
    public var isEmpty: Bool {
        detailImage.isEmpty &&
            title.isEmpty &&
            description.isEmpty
    }
}

extension WhatsNewPageView: _ViewEmptyChecking {
    public var isEmpty: Bool {
        whatsNewPages.isEmpty
    }
}

extension WritingAssistantAction: _ViewEmptyChecking {
    public var isEmpty: Bool {
        writingAssistantAction.isEmpty
    }
}

extension WritingAssistantForm: _ViewEmptyChecking {
    public var isEmpty: Bool {
        cancelAction.isEmpty &&
            doneAction.isEmpty &&
            closeAction.isEmpty &&
            backAction.isEmpty &&
            undoAction.isEmpty &&
            redoAction.isEmpty &&
            upVoteAction.isEmpty &&
            downVoteAction.isEmpty &&
            footnote.isEmpty
    }
}

extension Xmark: _ViewEmptyChecking {
    public var isEmpty: Bool {
        xmark.isEmpty
    }
}
