import UIKit

final class TravelSection: CardView {
    init(config: TravelConfig) {
        super.init()
        let title = TitleRow(title: "Travel")
        let sub   = BodyLabel(config.subtitle)
        content.addArrangedSubview(title)
        content.addArrangedSubview(sub)
    }
    required init?(coder: NSCoder) { fatalError() }
}
