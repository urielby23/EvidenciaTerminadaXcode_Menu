import UIKit

class ViewControllerJugadores: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var sideBarView: UIView!
    var tableView: UITableView!
    var isEnableSideBarView: Bool = false
    
    // Instancia de nuestra clase de datos
    let gestorJugadores = Jugador()
    
    // Lista de nombres para el menú
    let listaNombres = [
        "Jorge Campos", "Claudio Suárez", "Salvador Carmona",
        "Duilio Davino", "Pável Pardo", "Alberto García Aspe",
        "Jesús Arellano", "Cuauhtémoc Blanco", "Luis Hernández", "José Manuel Abundis"
    ]

    @IBOutlet weak var labelInfoJugadores: UILabel!
    @IBOutlet weak var ImageView: UIImageView!

    override func viewDidLoad() {
        super.viewDidLoad()
                    
            // Botón derecho: Para cerrar esta app y volver al menú principal
            // Usamos .plain o .stop para que se vea diferente
            let volverBtn = UIBarButtonItem(title: "Salir", style: .plain, target: self, action: #selector(cerrarApp))
            self.navigationItem.rightBarButtonItem = volverBtn
        
        let menuBtn = UIBarButtonItem(title: "Menu", style: .done, target: self, action: #selector(menuBtnClick))
        self.navigationItem.leftBarButtonItem = menuBtn
        
        labelInfoJugadores.text = "🏆 SELECCIÓN MEXICANA DE FUTBOL 🏆\nCAMPEONES CONFEDERACIONES 1999\n\nPresiona 'Menu' para conocer a las leyendas."
                
                // USAMOS TU IMAGEN DE ASSETS
                // !!! IMPORTANTE: Cambia "imagen_default" por el nombre exacto de tu imagen en Assets !!!
                ImageView.image = UIImage(named: "imagendefault")
        
        // Configuración de la SideBar
        sideBarView = UIView(frame: CGRect(x: 0, y: 0, width: 0, height: self.view.bounds.height))
        sideBarView.clipsToBounds = true // Evita que la tabla se vea cuando el ancho es 0
        
        // Configuración de la Tabla
        tableView = UITableView(frame: CGRect(x: 0, y: 0, width: 0, height: self.view.bounds.height))
        tableView.backgroundColor = .white
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        
        self.view.addSubview(sideBarView)
        self.sideBarView.addSubview(tableView)
        labelInfoJugadores.numberOfLines = 0
            
            // Esto asegura que el texto se ajuste correctamente
            labelInfoJugadores.lineBreakMode = .byWordWrapping
    }
    
    @objc func cerrarApp() {
        // Esto cierra el Navigation Controller completo y te regresa al menú de botones
        self.dismiss(animated: true, completion: nil)
    }

    @objc func menuBtnClick(){
        let anchoMenu = self.view.bounds.width / 1.5
        
        if isEnableSideBarView {
            UIView.animate(withDuration: 0.5) {
                self.sideBarView.frame = CGRect(x: 0, y: 0, width: 0, height: self.view.bounds.height)
                self.tableView.frame = CGRect(x: 0, y: 0, width: 0, height: self.view.bounds.height)
            }
            isEnableSideBarView = false
        } else {
            UIView.animate(withDuration: 0.5) {
                self.sideBarView.frame = CGRect(x: 0, y: 0, width: anchoMenu, height: self.view.bounds.height)
                self.tableView.frame = CGRect(x: 0, y: 0, width: anchoMenu, height: self.view.bounds.height)
            }
            isEnableSideBarView = true
        }
    }

    // MARK: - UITableView DataSource
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return listaNombres.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = listaNombres[indexPath.row]
        return cell
    }
    
    // MARK: - UITableView Delegate (Aquí ocurre la magia)
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let nombreSeleccionado = listaNombres[indexPath.row]
        
        // Creamos una variable para guardar el resultado de la tupla
        var resultado: (info: String, imagen: String)
        
        switch nombreSeleccionado {
        case "Jorge Campos":      resultado = gestorJugadores.mostrarJorgeCampos()
        case "Claudio Suárez":    resultado = gestorJugadores.mostrarClaudioSuarez()
        case "Salvador Carmona":  resultado = gestorJugadores.mostrarSalvadorCarmona()
        case "Duilio Davino":     resultado = gestorJugadores.mostrarDuilioDavino()
        case "Pável Pardo":       resultado = gestorJugadores.mostrarPavelPardo()
        case "Alberto García Aspe": resultado = gestorJugadores.mostrarGarciaAspe()
        case "Jesús Arellano":    resultado = gestorJugadores.mostrarJesusArellano()
        case "Cuauhtémoc Blanco": resultado = gestorJugadores.mostrarCuauhtemocBlanco()
        case "Luis Hernández":    resultado = gestorJugadores.mostrarLuisHernandez()
        case "José Manuel Abundis": resultado = gestorJugadores.mostrarJoseManuelAbundis()
        default: return
        }
        
        // ASIGNACIÓN A LA INTERFAZ
        self.labelInfoJugadores.text = resultado.info
        self.ImageView.image = UIImage(named: resultado.imagen)
        
        // Cerrar menú
        menuBtnClick()
    }
}
