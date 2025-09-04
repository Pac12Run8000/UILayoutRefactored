import UIKit

final class OffersSection: CardView {
    init(config: OffersConfig) {
        super.init()
        let title = TitleRow(title: "Chase Offers")
        let sub   = BodyLabel(config.subtitle)
        content.addArrangedSubview(title)
        content.addArrangedSubview(sub)
    }
    required init?(coder: NSCoder) { fatalError() }
}
