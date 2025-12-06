//
//  SignUpViewController.swift
//  Milestone3
//
//  Created by Jesse Bui on 2025-12-05.
//

import UIKit
import CoreData

class SignUpViewController: UIViewController {

    @IBOutlet weak var nameField: UITextField!
    @IBOutlet weak var emailField: UITextField!
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var createAccountButton: UIButton!
    
    let context = PersistenceController.shared.container.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    // Create Account Button
    @IBAction func registerTapped(_ sender: UIButton) {
        guard let name = nameField.text, !name.isEmpty,
              let email = emailField.text, !email.isEmpty,
              let password = passwordField.text, !password.isEmpty else {
            showAlert(message: "Please fill in all fields")
            return
        }

        // 1. Insert new User into Core Data
        let newUser = NSEntityDescription.insertNewObject(forEntityName: "User", into: context)
        newUser.setValue(name, forKey: "name")
        newUser.setValue(email, forKey: "email")
        newUser.setValue(password, forKey: "password")

        // 2. Save Context
        do {
            try context.save()
            print("User Saved")
            
            //print coredata path
            if let url = context.persistentStoreCoordinator?.persistentStores.first?.url {
                print("DB Path: \(url.path)")
            }
            let alert = UIAlertController(title: "Success", message: "Account Created", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
                // Go back to Login Screen
                self.navigationController?.popViewController(animated: true)
            }))
            present(alert, animated: true)
        } catch {
            print("Error saving user: \(error)")
            showAlert(message: "Database error. Try again.")
        }
    }
    
    // ACTION: Back to Login Button
    @IBAction func backToLoginTapped(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Alert", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
