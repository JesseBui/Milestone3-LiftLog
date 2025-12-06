import UIKit

class DashboardViewController: UIViewController {

    // Connect these 5 buttons from Storyboard
    @IBOutlet weak var startWorkoutButton: UIButton!
    @IBOutlet weak var createPlanButton: UIButton!
    @IBOutlet weak var savedPlansButton: UIButton!
    @IBOutlet weak var portfolioButton: UIButton!
    @IBOutlet weak var healthTrackingButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 1. Hide the default "Back" button so user can't swipe back to login
        navigationItem.hidesBackButton = true
        
        // 2. Add a "Log Out" button to the top right
        let logoutBtn = UIBarButtonItem(title: "Log Out", style: .plain, target: self, action: #selector(logoutTapped))
        logoutBtn.tintColor = .red
        navigationItem.rightBarButtonItem = logoutBtn
    }
    
    // Connect to "Start Workout" button
    @IBAction func startWorkoutTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "goToWorkoutSession", sender: self)
    }

//    // Connect to "Create Plan" button
//    @IBAction func createPlanTapped(_ sender: UIButton) {
//        performSegue(withIdentifier: "goToCreatePlan", sender: self)
//    }
//
//    // Connect to "Saved Plans" button
//    @IBAction func savedPlansTapped(_ sender: UIButton) {
//        performSegue(withIdentifier: "goToSavedPlans", sender: self)
//    }
//
//    // Connect to "Portfolio" button
//    @IBAction func portfolioTapped(_ sender: UIButton) {
//        performSegue(withIdentifier: "goToPortfolio", sender: self)
//    }
//
//    // Connect to "Health Tracking" button
//    @IBAction func healthTrackingTapped(_ sender: UIButton) {
//        performSegue(withIdentifier: "goToHealthTracking", sender: self)
//    }
    
    @objc func logoutTapped() {
        // Clear login state
        UserDefaults.standard.set(false, forKey: "isLoggedIn")
        // Go back to the very first screen (Login)
        navigationController?.popToRootViewController(animated: true)
    }
}
