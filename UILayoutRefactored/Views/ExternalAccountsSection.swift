import UIKit

final class ExternalAccountsSection: CardView {
    init(config: ExternalAccountsConfig) {
        super.init()
        let title = TitleRow(title: "External accounts")
        let body  = BodyLabel(config.blurb)
        let link  = PrimaryButton(title: "Link account")

        content.addArrangedSubview(title)
        content.addArrangedSubview(body)
        content.addArrangedSubview(link)
    }
    required init?(coder: NSCoder) { fatalError() }
}

