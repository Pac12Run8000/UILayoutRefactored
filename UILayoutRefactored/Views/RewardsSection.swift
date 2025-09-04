import UIKit

final class RewardsSection: CardView {
    init(config: RewardsConfig) {
        super.init()
        let title = TitleRow(title: "Rewards")
        let stat  = StatValue(valueText: config.points, captionText: "Amazon Rewards points")
        content.addArrangedSubview(title)
        content.addArrangedSubview(stat)
    }
    required init?(coder: NSCoder) { fatalError() }
}
