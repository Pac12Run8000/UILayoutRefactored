import UIKit

/// Primary filled button (e.g., “Pay card” / “Link account”)
final class PrimaryButton: UIButton {
    init(title: String) {
        super.init(frame: .zero)
        setTitle(title, for: .normal)
        titleLabel?.font = .boldSystemFont(ofSize: 15)
        backgroundColor = Theme.Color.accent
        setTitleColor(.white, for: .normal)
        layer.cornerRadius = Theme.Radius.button
        heightAnchor.constraint(equalToConstant: 40).isActive = true
        translatesAutoresizingMaskIntoConstraints = false
    }
    required init?(coder: NSCoder) { fatalError() }
}
