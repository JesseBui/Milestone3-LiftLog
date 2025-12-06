//
//  AddExerciseViewController.swift
//  Milestone3
//
//  Created by Abdulrahman Chalya on 2025-12-06.
//

import UIKit

class AddExerciseViewController: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var setsTextField: UITextField!
    @IBOutlet weak var repsTextField: UITextField!
    @IBOutlet weak var weightTextField: UITextField!

    weak var delegate: AddExerciseDelegate?

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Add Exercise"

        setsTextField.keyboardType = .numberPad
        repsTextField.keyboardType = .numberPad
        weightTextField.keyboardType = .decimalPad
    }

    @IBAction func saveButtonTapped(_ sender: UIButton) {
        guard let name = nameTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines),
              !name.isEmpty else {
            showAlert("Missing Name", "Please enter an exercise name.")
            return
        }

        let sets = Int(setsTextField.text ?? "") ?? 0
        let reps = Int(repsTextField.text ?? "") ?? 0
        let weight = Double(weightTextField.text ?? "") ?? 0.0

        let exercise = ExercisePlan(name: name,
                                    sets: sets,
                                    reps: reps,
                                    weight: weight)

        delegate?.didAddExercise(exercise)
        navigationController?.popViewController(animated: true)
    }

    private func showAlert(_ title: String, _ message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
