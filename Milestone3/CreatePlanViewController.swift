//
//  CreatePlanViewController.swift
//  Milestone3
//
//  Created by Abdulrahman Chalya on 2025-12-06.
//

import Foundation

struct ExercisePlan {
    let name: String
    let sets: Int
    let reps: Int
    let weight: Double
}

protocol AddExerciseDelegate: AnyObject {
    func didAddExercise(_ exercise: ExercisePlan)
}

import UIKit

class CreatePlanViewController: UIViewController,
                                UITableViewDataSource,
                                UITableViewDelegate,
                                AddExerciseDelegate {

    // MARK: - Outlets
    @IBOutlet weak var titleTextField: UITextField!
    @IBOutlet weak var exerciseTableView: UITableView!

    // MARK: - Data
    var exercises: [ExercisePlan] = []

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Create Plan"

        exerciseTableView.dataSource = self
        exerciseTableView.delegate = self

        // simple cell
        exerciseTableView.register(UITableViewCell.self, forCellReuseIdentifier: "ExerciseCell")
    }

    // MARK: - AddExerciseDelegate
    func didAddExercise(_ exercise: ExercisePlan) {
        exercises.append(exercise)
        exerciseTableView.reloadData()
    }

    // MARK: - TableView

    func tableView(_ tableView: UITableView,
                   numberOfRowsInSection section: Int) -> Int {
        return exercises.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExerciseCell", for: indexPath)

        let ex = exercises[indexPath.row]
        cell.textLabel?.numberOfLines = 0
        cell.textLabel?.text = "\(ex.name) – \(ex.sets)x\(ex.reps)  (\(ex.weight) kg)"

        return cell
    }

    // Optional: delete on swipe
    func tableView(_ tableView: UITableView,
                   commit editingStyle: UITableViewCell.EditingStyle,
                   forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            exercises.remove(at: indexPath.row)
            tableView.deleteRows(at: [indexPath], with: .automatic)
        }
    }

    // MARK: - Actions

    @IBAction func saveButtonTapped(_ sender: UIButton) {
        let title = titleTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines)
        if title?.isEmpty ?? true {
            showAlert(title: "Missing Title",
                      message: "Please enter a name for your plan before saving.")
            return
        }

        if exercises.isEmpty {
            showAlert(title: "No Exercises",
                      message: "Add at least one exercise to the plan.")
            return
        }

        // For this milestone we just show a confirmation.
        // (You could later save to Core Data or UserDefaults.)
        showAlert(title: "Plan Saved",
                  message: "Plan \"\(title!)\" with \(exercises.count) exercises was saved (in memory).")
    }

    private func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    // MARK: - Navigation

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToAddExercise" {
            if let dest = segue.destination as? AddExerciseViewController {
                dest.delegate = self
            }
        }
    }
}
