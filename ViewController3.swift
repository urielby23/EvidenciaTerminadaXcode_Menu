//
//  ViewController.swift
//  ToDoListApp
//
//  Created by laclavees12345 on 06/02/26.
//

/*
 ─────────────────────────────────────────────
 HERRAMIENTAS QUE UTILIZA LA APP
 ─────────────────────────────────────────────
 - UIKit: Framework principal para crear la interfaz gráfica.
 - UIViewController: Controla la pantalla principal.
 - UITableView: Muestra la lista de tareas.
 - UITableViewDelegate y UITableViewDataSource:
   Permiten manejar los datos y el comportamiento de la tabla.
 - UIAlertController: Se usa para agregar nuevas tareas mediante un alert.
 - UIBarButtonItem: Botones para agregar, eliminar y completar tareas.
 
 ─────────────────────────────────────────────
 CÓMO FUNCIONA LA APP
 ─────────────────────────────────────────────
 1. El usuario agrega una tarea usando el botón "Agregar".
 2. El texto ingresado se guarda como una nueva instancia de la clase Tareas.
 3. Las tareas se muestran en una tabla (UITableView).
 4. El usuario puede seleccionar una tarea y:
    - Marcarla como completada (cambia su estado).
    - Eliminarla de la lista.
 5. Cada tarea tiene un nombre y un estado (Pendiente o Completada).
 ─────────────────────────────────────────────
 */


import UIKit

// MARK: - Clase Tareas
class Tareas {
    
    private var nombre: String
    private var estado: String
    
    init(nombre: String) {
        self.nombre = nombre
        self.estado = "Pendiente"
    }
    
    // GET y SET de nombre
    func getNombre() -> String {
        return nombre
    }
    
    func setNombre(_ nombre: String) {
        self.nombre = nombre
    }
    
    // GET y SET de estado
    func getEstado() -> String {
        return estado
    }
    
    func setEstado(_ estado: String) {
        self.estado = estado
    }
    
    // Método para completar la tarea
    func completeTask() {
        estado = "Completada"
    }
}

// MARK: - ViewController
class ViewController3: ViewControllerSalir, UITableViewDelegate, UITableViewDataSource{
    
    var items = [Tareas]()

    @IBOutlet weak var table: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        table.delegate = self
        table.dataSource = self
    }
    
    @IBAction func deleteBtnPressed(_ sender: UIBarButtonItem) {
        if let indexPath = table.indexPathForSelectedRow {
            items.remove(at: indexPath.row)
            table.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    @IBAction func completeTaskBtnPressed(_ sender: UIBarButtonItem) {
        if let indexPath = table.indexPathForSelectedRow {
            items[indexPath.row].completeTask()
            table.reloadRows(at: [indexPath], with: .automatic)
        }
    }
   
    @IBAction func addBtnPressed(_ sender: UIBarButtonItem) {
        
        var textField = UITextField()
            
        let alert = UIAlertController(title: "Nueva tarea", message: "", preferredStyle: .alert)
        
        let cancel = UIAlertAction(title: "CANCELAR", style: .default)
        
        let save = UIAlertAction(title: "GUARDAR", style: .default) { _ in
            if let texto = textField.text {
                let nuevaTarea = Tareas(nombre: texto)
                self.items.append(nuevaTarea)
                self.table.reloadData()
            }
        }
        
        alert.addTextField { text in
            textField = text
            textField.placeholder = "Agrega una tarea"
        }
    
        alert.addAction(cancel)
        alert.addAction(save)
        
        self.present(alert, animated: true)
    }
}

// MARK: - TableView Extension
extension ViewController3 {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        let tarea = items[indexPath.row]
        cell.textLabel?.text = "\(tarea.getEstado()): \(tarea.getNombre())"
        
        return cell
    }
}
