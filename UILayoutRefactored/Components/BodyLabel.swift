import UIKit

/// Plain subtitle text (wraps)
final class BodyLabel: UILabel {
    init(_ text: String) {
        super.init(frame: .zero)
        self.text = text
        numberOfLines = 0
        font = .systemFont(ofSize: 14)
        textColor = Theme.Color.subtitle
        translatesAutoresizingMaskIntoConstraints = false
    }
    required init?(coder: NSCoder) { fatalError() }
}
