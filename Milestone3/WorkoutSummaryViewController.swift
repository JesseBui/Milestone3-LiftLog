//
//  WorkoutSummaryViewController.swift
//  Milestone3
//
//  Created by Jesse Bui on 2025-12-05.
//

//
//  WorkoutSummaryViewController.swift
//  Milestone3
//
//  Created by Jesse Bui on 2025-12-05.
//

import UIKit
import CoreData

class WorkoutSummaryViewController: UIViewController {
    @IBOutlet weak var totalSetsLabel: UILabel!
    @IBOutlet weak var totalRepsLabel: UILabel!
    @IBOutlet weak var notesTextField: UITextField!
    @IBOutlet weak var saveButton: UIButton!

    // MARK: - Data Variables
    var setsCompleted: Int = 0
    var repsCompleted: Int = 0
    var exerciseName: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if !exerciseName.isEmpty {
            self.title = "Summary: \(exerciseName)"
        }
        
        totalSetsLabel.text = "Total Sets: \(setsCompleted)"
        totalRepsLabel.text = "Total Reps: \(repsCompleted)"
    }

    @IBAction func saveSummaryTapped(_ sender: UIButton) {
        saveToCoreData()
    }
    
    func saveToCoreData() {
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        
        let context = appDelegate.persistentContainer.viewContext
        
        let newWorkout = NSEntityDescription.insertNewObject(forEntityName: "WorkoutHistory", into: context)
        
        newWorkout.setValue(exerciseName, forKey: "name")
        newWorkout.setValue(setsCompleted, forKey: "sets")
        newWorkout.setValue(repsCompleted, forKey: "reps")
        newWorkout.setValue(Date(), forKey: "date")
        newWorkout.setValue(notesTextField.text ?? "", forKey: "notes")
        
        do {
            try context.save()
            print("Saved successfully!")
            if let url = context.persistentStoreCoordinator?.persistentStores.first?.url {
                print("DB Path: \(url.path)")
            }
            navigationController?.popToRootViewController(animated: true)
        } catch {
            print("Error saving to Core Data: \(error)")
        }
    }
}
