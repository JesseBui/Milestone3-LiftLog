//
//  SavedPlansViewController.swift
//  Milestone3
//
//  Created by Abdulrahman Chalya on 2025-12-06.
//

import UIKit
import CoreData

class SavedPlansViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    var workouts: [WorkoutHistory] = []
    let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Saved Plans"
        tableView.dataSource = self
        tableView.delegate = self
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        fetchWorkouts()
    }

    func fetchWorkouts() {
        let request: NSFetchRequest<WorkoutHistory> = WorkoutHistory.fetchRequest()
        let sort = NSSortDescriptor(key: "date", ascending: false)
        request.sortDescriptors = [sort]

        do {
            workouts = try context.fetch(request)
            tableView.reloadData()
        } catch {
            print("Error fetching workouts: \(error)")
        }
    }

    // MARK: - TableView

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return workouts.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PlanCell", for: indexPath)

        let workout = workouts[indexPath.row]
        cell.textLabel?.text = workout.name ?? "Workout"

        if let date = workout.date {
            let f = DateFormatter()
            f.dateStyle = .medium
            cell.detailTextLabel?.text = f.string(from: date)
        } else {
            cell.detailTextLabel?.text = ""
        }

        return cell
    }
}
