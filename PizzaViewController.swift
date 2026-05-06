import UIKit

class PizzaViewController: UIViewController, UIPickerViewDelegate, UIPickerViewDataSource {
    
    @IBOutlet weak var labelTicket: UILabel!
    @IBOutlet weak var txtTelefono: UIView!
    @IBOutlet weak var pickerMetodoPago: UIPickerView!
    @IBOutlet weak var txtReferenciasUbi: UITextField!
    @IBOutlet weak var txtNumeroUbi: UITextField!
    @IBOutlet weak var txtCalleUbi: UITextField!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtUser: UITextField!
    
    @IBOutlet weak var labelPrecioPizza: UILabel!
    @IBOutlet weak var SizePizza: UIPickerView!
    @IBOutlet weak var pickerTipoPizza: UIPickerView!
    @IBOutlet weak var pickerCondimentosPizza: UIPickerView!
    @IBOutlet weak var txtPasswordNew: UITextField!
    @IBOutlet weak var txtUserNew: UITextField!
    let sistemaLogin = PizzaLogin()
    
    let metodosPago = ["Efectivo", "Tarjeta"]
    
    let tiposDePizza = ["Hawaiana", "Peperoni", "Mexicana", "Cuatro Quesos", "Vegetariana"]
        let condimentos = ["Extra Queso", "Champi–ones", "Pi–a", "Jalape–os", "Salsa BBQ"]
        let tama–os = ["Chica", "Mediana", "Grande"]

    override func viewDidLoad() {
        super.viewDidLoad()
        
        pickerTipoPizza?.delegate = self
        pickerTipoPizza?.dataSource = self
        
        pickerCondimentosPizza?.delegate = self
        pickerCondimentosPizza?.dataSource = self
        
        pickerMetodoPago?.delegate = self
        pickerMetodoPago?.dataSource = self
        
        SizePizza?.delegate = self
        SizePizza?.dataSource = self
        
        if labelPrecioPizza != nil {
            actualizarPrecioEnPantalla(filaSeleccionada: 0)
        }
        if labelTicket != nil {
                generarTicket()
            }

        print("Configuraci—n de Pickers procesada con seguridad")
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView == pickerTipoPizza { return tiposDePizza.count }
        if pickerView == pickerCondimentosPizza { return condimentos.count }
        if pickerView == SizePizza { return tama–os.count }
        // Nuevo:
        if pickerView == pickerMetodoPago { return metodosPago.count }
        return 0
    }

    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView == pickerTipoPizza { return tiposDePizza[row] }
        if pickerView == pickerCondimentosPizza { return condimentos[row] }
        if pickerView == SizePizza { return tama–os[row] }
        // Nuevo:
        if pickerView == pickerMetodoPago { return metodosPago[row] }
        return nil
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView == SizePizza {
            actualizarPrecioEnPantalla(filaSeleccionada: row)
        }}
    
    func actualizarPrecioEnPantalla(filaSeleccionada: Int) {
        let miPizza = Pizza()
        miPizza.size = tama–os[filaSeleccionada]
        

        labelPrecioPizza?.text = String(format: "$%.2f", miPizza.precio)
    }

    
    func navegarAVentana(idDelStoryboard: String) {
        let storyboard = UIStoryboard(name: "PizzaMain", bundle: nil)

        let ventanaDestino = storyboard.instantiateViewController(withIdentifier: idDelStoryboard)

        ventanaDestino.modalPresentationStyle = .fullScreen
        
        self.present(ventanaDestino, animated: true, completion: nil)
    }

    @IBAction func btnIniciarSesion(_ sender: Any) {
        sistemaLogin.usuario = txtUser.text ?? ""
        sistemaLogin.contrasena = txtPassword.text ?? ""

        let resultado = sistemaLogin.verificarCredenciales()
        
        if resultado.existe {
            mostrarAlerta(titulo: "Áƒxito!", mensaje: resultado.mensaje) {
                self.navegarAVentana(idDelStoryboard: "VentanaOrdenPizza")
            }
        } else {
            mostrarAlerta(titulo: "Error de Acceso", mensaje: resultado.mensaje)
        }
    }

    func mostrarAlerta(titulo: String, mensaje: String, completar: (() -> Void)? = nil) {
        let alerta = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        
        let accionOK = UIAlertAction(title: "OK", style: .default) { _ in
            completar?()
        }
        
        alerta.addAction(accionOK)
        self.present(alerta, animated: true)
    }
    
    @IBAction func btnRegistrar(_ sender: Any) {
        let user = txtUserNew.text ?? ""
        let pass = txtPasswordNew.text ?? ""
        
        if !user.isEmpty && !pass.isEmpty {
            PizzaLogin.usuariosRegistrados[user] = pass
            
            let alerta = UIAlertController(title: "Registro", message: "Usuario \(user) registrado con Žxito", preferredStyle: .alert)
            
            alerta.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
                self.navegarAVentana(idDelStoryboard: "LoginVentana")
            }))
            
            self.present(alerta, animated: true)
        }
    }
    @IBAction func btnRegistrarPizza(_ sender: Any) {
        let userActivo = PizzaLogin.usuarioSesionActual
        
        if userActivo.isEmpty {
            mostrarAlerta(titulo: "Error", mensaje: "No hay una sesi—n activa.")
            return
        }

        guard let pickerTipo = pickerTipoPizza,
              let pickerCond = pickerCondimentosPizza,
              let pickerSize = SizePizza else {
            print("Error: Los Pickers no est‡n disponibles en esta pantalla.")
            return
        }

        let miPizza = Pizza()
        
        let filaTipo = pickerTipo.selectedRow(inComponent: 0)
        let filaCondimento = pickerCond.selectedRow(inComponent: 0)
        let filaSize = pickerSize.selectedRow(inComponent: 0)
        
        miPizza.tipoPizza = tiposDePizza[filaTipo]
        miPizza.condimentos = condimentos[filaCondimento]
        miPizza.size = tama–os[filaSize]
        

        miPizza.guardarOrden(para: userActivo)
        
        mostrarAlerta(titulo: "Pedido Listo", mensaje: "\(userActivo), tu pizza ha sido guardada.") {
            self.navegarAVentana(idDelStoryboard: "ventanaUbicacionPago")
        }
    }
    @IBAction func btnCancelarPizza(_ sender: Any) {
        let userActivo = PizzaLogin.usuarioSesionActual
        
        let alerta = UIAlertController(title: "Cancelar Pedido",
                                       message: "À\(userActivo), seguro que quieres cancelar? Volver‡s al inicio.",
                                       preferredStyle: .alert)

        let accionSi = UIAlertAction(title: "S’, salir", style: .destructive) { _ in
            PizzaLogin.usuarioSesionActual = ""

            self.navigationController?.popToRootViewController(animated: true)
        }
        
        let accionNo = UIAlertAction(title: "No, seguir", style: .cancel, handler: nil)
        
        alerta.addAction(accionSi)
        alerta.addAction(accionNo)
        
        self.present(alerta, animated: true, completion: nil)
    }
    
    
 
    @IBAction func btnRegistrarPago(_ sender: Any) {
        let misDatos = Datos()

        let fila = pickerMetodoPago?.selectedRow(inComponent: 0) ?? 0
        Datos.metodoGlobal = metodosPago[fila]
        
        misDatos.calle = txtCalleUbi.text ?? ""
        misDatos.referencias = txtReferenciasUbi.text ?? ""
        
        if let telField = txtTelefono as? UITextField { misDatos.telefono = telField.text ?? "" }
        
        mostrarAlerta(titulo: "ÁPedido en camino!", mensaje: "Generando tu ticket...") {
            self.navegarAVentana(idDelStoryboard: "ventanaTicket")
        }
    }
    func generarTicket() {
        guard let ticketLabel = labelTicket else { return }
        
        let usuario = PizzaLogin.usuarioSesionActual
        let pizzaClase = Pizza()
        
        if let detallesPizza = pizzaClase.obtenerOrden(de: usuario) {
            let tipo = detallesPizza["tipo"] ?? "N/A"
            let tamano = detallesPizza["tama–o"] ?? "N/A"
            let ingredientes = detallesPizza["condimentos"] ?? "N/A"
            let total = detallesPizza["precio"] ?? "$0.00"
            
            let calle = txtCalleUbi?.text ?? "Domicilio registrado"
            let metodo = Datos.metodoGlobal

            let textoTicket = """
            * PIZZA CHRIS TICKET *
            
            CLIENTE: \(usuario)
            ------------------
            ORDEN:
            Pizza: \(tipo)
            Tama–o: \(tamano)
            Ingredientes: \(ingredientes)
            
            ENTREGA:
            Direcci—n: \(calle)
            Pago: \(metodo)
            -------------------
            TOTAL: \(total)
            
            ÁBuen provecho!
            """
            
            ticketLabel.text = textoTicket
            ticketLabel.numberOfLines = 0
        }
    }
    @IBAction func btnSalirMenu(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let menuVC = storyboard.instantiateViewController(withIdentifier: "Menu")
            
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                window.rootViewController = menuVC
                
                UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
            }
    }
    @IBAction func btnSalirPizza(_ sender: Any) {
        let storyboard = UIStoryboard(name: "PizzaMain", bundle: nil)
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVentana")
        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
}


