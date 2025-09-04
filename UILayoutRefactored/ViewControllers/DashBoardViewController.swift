import UIKit

final class DashboardViewController: UIViewController {

    // MARK: - Views

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let stack = UIStackView()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        configureView()
        configureScrollHierarchy()
        configureStack()
        addSections()
    }

    // MARK: - Setup

    private func configureView() {
        title = "Credit cards"
        view.backgroundColor = Theme.Color.bg
    }

    private func configureScrollHierarchy() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        // Pin scrollView to the safe area
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])

        // Pin contentView to the scrollView's content layout guide
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),

            // Make content width match the scrollView's frame width
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }

    private func configureStack() {
        stack.axis = .vertical
        stack.spacing = Theme.Spacing.md
        stack.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: contentView.topAnchor, constant: Theme.Spacing.md),
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: Theme.Spacing.md),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -Theme.Spacing.md),
            stack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -Theme.Spacing.md)
        ])
    }

    private func addSections() {
        // Credit card summary
        let cardSection = CardSummarySection(config:
            .init(
                productTitle: "Prime Visa (...9410)",
                balance: "$1,253.69",
                dueDate: "Sep 27, 2025",
                minimumDue: "$35.00",
                lastStatement: "$1,253.69",
                availableCredit: "$13,043.37"
            )
        )

        // Rewards
        let rewardsSection = RewardsSection(config: .init(points: "204,583"))

        // Travel
        let travelSection = TravelSection(config: .init(subtitle: "Explore adventures around the world"))

        // External accounts
        let externalAccounts = ExternalAccountsSection(
            config: .init(
                blurb: "Link your external accounts to better organize your money, budget and plan for the future."
            )
        )

        // Offers
        let offersSection = OffersSection(config: .init(subtitle: "Add deals, shop and get cash back"))

        // Add to stack
        [cardSection, rewardsSection, travelSection, externalAccounts, offersSection]
            .forEach { stack.addArrangedSubview($0) }
    }
}
