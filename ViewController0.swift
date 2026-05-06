import UIKit

// Heredamos de SalirViewController para tener el botón fijo "Salir"
class ViewController0: ViewControllerSalir {

    @IBOutlet weak var txtNombre: UITextField!
    @IBOutlet weak var txtColor: UITextField!
    @IBOutlet weak var txtEdad: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Configuración extra si se necesita
        txtNombre.placeholder = "Escribe tu nombre"
        txtColor.placeholder = "Escribe tu color favorito"
        txtEdad.placeholder = "Escribe tu edad"
    }
    
    // Acción del botón "Imprimir"
    @IBAction func btnImprimir(_ sender: Any) {
        let nombre = txtNombre.text ?? "Sin nombre"
        let color = txtColor.text ?? "Sin color"
        let edad = txtEdad.text ?? "Sin edad"

        let mensaje = """
        Nombre: \(nombre)
        Color favorito: \(color)
        Edad: \(edad)
        """

        let alert = UIAlertController(title: "Tus Datos",
                                      message: mensaje,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))

        // Mostrar alerta
        self.present(alert, animated: true, completion: nil)
    }
}

