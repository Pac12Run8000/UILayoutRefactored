import UIKit

final class StatValue: UIView {
    let value = UILabel()
    let caption = UILabel()

    init(valueText: String, captionText: String? = nil) {
        super.init(frame: .zero)
        value.text = valueText
        value.font = .systemFont(ofSize: 34, weight: .semibold)
        value.setContentCompressionResistancePriority(.required, for: .vertical)

        let v = UIStackView(axis: .vertical, spacing: Theme.Spacing.xs)
        v.addArrangedSubview(value)

        if let captionText {
            caption.text = captionText
            caption.textColor = Theme.Color.subtitle
            caption.font = .systemFont(ofSize: 13)
            v.addArrangedSubview(caption)
        }

        addSubview(v)
        v.pinEdges(to: self)
        translatesAutoresizingMaskIntoConstraints = false
    }
    required init?(coder: NSCoder) { fatalError() }
}
