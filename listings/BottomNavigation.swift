
import UIKit
class BottomNavigation: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .red
        
        setup()
    }
    
    private let containerView: UIView = {
        let containerView = UIView()
        containerView.backgroundColor = .yellow
        return containerView
    }()
    
    func setup() {
        let bottomNav = CustomBottomNaviationController()
        bottomNav.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(bottomNav)
        view.addSubview(containerView)
        containerView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            bottomNav.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomNav.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomNav.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomNav.heightAnchor.constraint(equalToConstant: 70),
            containerView.topAnchor.constraint(equalTo: view.topAnchor),
            containerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: bottomNav.topAnchor)
        ])
        
        bottomNav.onTabSelected = { [weak self] index in
        guard let self = self else { return }

            print("T: \(index)")
            switchView()
        }
    }
    
    
    func switchView() {
        containerView.backgroundColor = .clear
        containerView.backgroundColor = .black
        
    }
}
