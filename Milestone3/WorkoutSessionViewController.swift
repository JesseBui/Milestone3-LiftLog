//
//  WorkoutSessionViewController.swift
//  Milestone3
//
//  Created by Jesse Bui on 2025-12-05.
//


import UIKit

class WorkoutSessionViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var exerciseNameTextField: UITextField!
    @IBOutlet weak var setLabel: UILabel!
    @IBOutlet weak var repsTextField: UITextField!
    
    @IBOutlet weak var plusButton: UIButton!
    @IBOutlet weak var minusButton: UIButton!
    @IBOutlet weak var endWorkoutButton: UIButton!
    
    var currentSet: Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateSetLabel()
        
        // Setup Reps Input
        if let repsField = repsTextField {
            repsField.keyboardType = .numberPad
            repsField.placeholder = "0"
        }
        
        // Setup Exercise Name Input
        if let nameField = exerciseNameTextField {
            nameField.placeholder = "Enter Exercise Name"
            nameField.autocapitalizationType = .words
        }
        
        // Hide Back Button
        navigationItem.hidesBackButton = true
    }
    
    func updateSetLabel() {
        setLabel.text = "Set: \(currentSet)"
    }
    
    @IBAction func plusTapped(_ sender: UIButton) {
        currentSet += 1
        updateSetLabel()
    }
    
    @IBAction func minusTapped(_ sender: UIButton) {
        if currentSet > 1 {
            currentSet -= 1
            updateSetLabel()
        }
    }
    
    @IBAction func endWorkoutTapped(_ sender: UIButton) {
        performSegue(withIdentifier: "goToSummary", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToSummary" {
            
            let destinationVC = segue.destination as! WorkoutSummaryViewController
            
            // 1. Pass Sets
            destinationVC.setsCompleted = currentSet
            
            // 2. Pass Reps
            if let repsText = repsTextField.text, let repsInt = Int(repsText) {
                destinationVC.repsCompleted = repsInt
            } else {
                destinationVC.repsCompleted = 0
            }
            
            // If the field is empty, default to "Unknown Workout"
            destinationVC.exerciseName = exerciseNameTextField.text ?? "Unknown Workout"
        }
    }
}
