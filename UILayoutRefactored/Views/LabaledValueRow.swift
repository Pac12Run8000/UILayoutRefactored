import UIKit

/// Two small labels side-by-side (e.g., “Payment due” and “Minimum due”)
final class LabeledValueRow: UIView {
    struct Item { let title: String; let value: String }
    init(left: Item, right: Item) {
        super.init(frame: .zero)

        func column(_ item: Item) -> UIStackView {
            let title = UILabel()
            title.text = item.title
            title.textColor = Theme.Color.subtitle
            title.font = .systemFont(ofSize: 13)

            let value = UILabel()
            value.text = item.value
            value.font = .systemFont(ofSize: 16, weight: .semibold)

            let v = UIStackView(axis: .vertical, spacing: Theme.Spacing.xxs)
            v.addArrangedSubview(title)
            v.addArrangedSubview(value)
            return v
        }

        let h = UIStackView(axis: .horizontal, spacing: Theme.Spacing.md)
        h.distribution = .fillEqually
        h.addArrangedSubview(column(left))
        h.addArrangedSubview(column(right))

        addSubview(h)
        h.pinEdges(to: self)
        translatesAutoresizingMaskIntoConstraints = false
    }
    required init?(coder: NSCoder) { fatalError() }
}

