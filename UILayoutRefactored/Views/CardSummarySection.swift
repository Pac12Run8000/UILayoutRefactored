import UIKit

final class CardSummarySection: CardView {
    init(config: CardSummaryConfig) {
        super.init()

        // Title row with "More" button
        let title = TitleRow(title: config.productTitle)
        let more = UIButton(type: .system)
        more.setTitle("More", for: .normal)
        more.setImage(UIImage(systemName: "chevron.down"), for: .normal)
        more.semanticContentAttribute = .forceRightToLeft
        title.trailing.addArrangedSubview(more)

        // Big balance
        let stat = StatValue(valueText: config.balance, captionText: "Current balance")

        // 2-column row: due + minimum
        let duo = LabeledValueRow(
            left: .init(title: "Payment due date", value: config.dueDate),
            right: .init(title: "Minimum payment due", value: config.minimumDue)
        )

        // 2-column row: last statement + available credit
        let duo2 = LabeledValueRow(
            left: .init(title: "Last statement balance", value: config.lastStatement),
            right: .init(title: "Available credit", value: config.availableCredit)
        )

        let pay = PrimaryButton(title: "Pay card")

        content.setCustomSpacing(Theme.Spacing.sm, after: title)
        content.addArrangedSubview(title)
        content.addArrangedSubview(stat)
        content.addArrangedSubview(duo)
        let divider = UIView(); divider.backgroundColor = Theme.Color.divider; divider.heightAnchor.constraint(equalToConstant: 1/UIScreen.main.scale).isActive = true
        content.addArrangedSubview(divider)
        content.addArrangedSubview(duo2)
        content.addArrangedSubview(pay)
    }
    required init?(coder: NSCoder) { fatalError() }
}
