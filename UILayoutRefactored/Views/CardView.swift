import UIKit

class CardView: UIView {
    let content = UIStackView(axis: .vertical, spacing: Theme.Spacing.sm)
    init() {
        super.init(frame: .zero)
        backgroundColor = Theme.Color.card
        layer.cornerRadius = Theme.Radius.card
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.06
        layer.shadowRadius = 6
        layer.shadowOffset = CGSize(width: 0, height: 2)
        translatesAutoresizingMaskIntoConstraints = false

        addSubview(content)
        content.translatesAutoresizingMaskIntoConstraints = false
        content.pinEdges(to: self, inset: Theme.Spacing.md)
    }
    required init?(coder: NSCoder) { fatalError() }
}
