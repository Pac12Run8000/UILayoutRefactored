import UIKit

final class TitleRow: UIView {
    let titleLabel = UILabel()
    let trailing = UIStackView(axis: .horizontal, spacing: Theme.Spacing.xs, alignment: .center)

    init(title: String) {
        super.init(frame: .zero)
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 16, weight: .semibold)

        let h = UIStackView(axis: .horizontal, spacing: Theme.Spacing.sm, alignment: .center)
        h.addArrangedSubview(titleLabel)
        h.addArrangedSubview(UIView()) // spacer
        h.addArrangedSubview(trailing)

        addSubview(h)
        h.pinEdges(to: self)
        translatesAutoresizingMaskIntoConstraints = false
    }
    required init?(coder: NSCoder) { fatalError() }
}
