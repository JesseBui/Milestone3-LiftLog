//
//  ViewController.swift
//  Milestone3
//
//  Created by Jesse Bui on 2025-12-05.
//

import UIKit
import CoreData

class ViewController: UIViewController {

    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var loginButton: UIButton!
    

    let context = PersistenceController.shared.container.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()
        setupStyling()
        checkIfAlreadyLoggedIn()
    }

    func setupStyling() {
        passwordField.isSecureTextEntry = true
        loginButton.layer.cornerRadius = 10
    }

    private func checkIfAlreadyLoggedIn() {
        if UserDefaults.standard.bool(forKey: "isLoggedIn") {
            performSegue(withIdentifier: "goToDashboard", sender: self)
        }
    }

    @IBAction func loginTapped(_ sender: UIButton) {
        guard let email = emailField.text, !email.isEmpty,
              let password = passwordField.text, !password.isEmpty else {
            showAlert(message: "Please fill in all fields")
            return
        }

        let request = NSFetchRequest<NSManagedObject>(entityName: "User")
        request.predicate = NSPredicate(format: "email == %@ AND password == %@", email, password)

        do {
            let results = try context.fetch(request)
            if results.count > 0 {
                UserDefaults.standard.set(true, forKey: "isLoggedIn")
                performSegue(withIdentifier: "goToDashboard", sender: self)
            } else {
                showAlert(message: "Invalid email or password")
            }
        } catch {
            showAlert(message: "Database error")
        }
    }
    
    @IBAction func createAccountTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "goToSignUp", sender: self)
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

struct PersistenceController {
    static let shared = PersistenceController()
    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: "Milestone3")
        container.loadPersistentStores { (storeDescription, error) in
            if let error = error as NSError? {
                fatalError("Unresolved error \(error), \(error.userInfo)")
            }
        }
    }
}
