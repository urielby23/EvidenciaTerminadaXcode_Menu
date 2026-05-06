import UIKit
import AVFoundation
import Photos

// MARK: - Modelo de Usuario
struct User {
    var name: String
    var password: String
}

// MARK: - Pantalla de Login y Registro
class ViewControllerVinos: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet weak var txtNameLogin: UITextField!
    @IBOutlet weak var txtPasswordLogin: UITextField!
    
    @IBOutlet weak var txtNameSignUp: UITextField!
    @IBOutlet weak var txtPasswordSignUp: UITextField!
    @IBOutlet weak var txtConfirmPasswordSingUp: UITextField!

    // Base de datos temporal de usuarios
    static var registeredUsers: [User] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Agregamos el botón de salir a la barra de navegación si existe
        configurarBotonSalir()
    }
    
    func configurarBotonSalir() {
        let volverBtn = UIBarButtonItem(title: "Salir", style: .plain, target: self, action: #selector(cerrarApp))
        self.navigationItem.rightBarButtonItem = volverBtn
    }

    @objc func cerrarApp() {
        // En iOS no se "cierra" la app programáticamente por reglas de Apple,
        // pero esta acción sirve para volver a la pantalla inicial o hacer dismiss
        self.dismiss(animated: true, completion: nil)
    }

    // Función auxiliar para mostrar alertas
    func mostrarAlerta(titulo: String, mensaje: String) {
        let alerta = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        alerta.addAction(UIAlertAction(title: "Aceptar", style: .default))
        self.present(alerta, animated: true)
    }

    // MARK: - Registro
    @IBAction func btnSignUp(_ sender: Any) {
        guard let name = txtNameSignUp.text, !name.isEmpty,
              let password = txtPasswordSignUp.text, !password.isEmpty,
              let confirmPassword = txtConfirmPasswordSingUp.text else {
            mostrarAlerta(titulo: "Campos Vacíos", mensaje: "Por favor, llena todos los campos de registro")
            return
        }

        if password == confirmPassword {
            let newUser = User(name: name, password: password)
            ViewControllerVinos.registeredUsers.append(newUser)
            
            let alerta = UIAlertController(title: "Éxito", message: "Usuario \(newUser.name) guardado correctamente.", preferredStyle: .alert)
            
            let accionAceptar = UIAlertAction(title: "Aceptar", style: .default) { _ in
                self.irAPantallaInicio()
            }
            
            alerta.addAction(accionAceptar)
            self.present(alerta, animated: true)
            
            // Limpiar campos
            txtNameSignUp.text = ""
            txtPasswordSignUp.text = ""
            txtConfirmPasswordSingUp.text = ""
        } else {
            mostrarAlerta(titulo: "Error", mensaje: "Las contraseñas no coinciden.")
        }
    }

    func irAPantallaInicio() {
        let storyboard = UIStoryboard(name: "MainVinos", bundle: nil)
        if let inicioVC = storyboard.instantiateViewController(withIdentifier: "Inicio") as? UIViewController {
            inicioVC.modalPresentationStyle = .fullScreen
            self.present(inicioVC, animated: true, completion: nil)
        }
    }

    // MARK: - Login
    @IBAction func btnLogin(_ sender: Any) {
        guard let name = txtNameLogin.text, let password = txtPasswordLogin.text else { return }

        let userFound = ViewControllerVinos.registeredUsers.first { $0.name == name && $0.password == password }

        if userFound != nil {
            verificarPermisosYCamara()
        } else {
            mostrarAlerta(titulo: "Login Fallido", mensaje: "Error: Usuario no encontrado o datos incorrectos.")
        }
    }

    // MARK: - Flujo de Cámara
    func verificarPermisosYCamara() {
        AVCaptureDevice.requestAccess(for: .video) { concedidoCamara in
            PHPhotoLibrary.requestAuthorization { estadoFotos in
                DispatchQueue.main.async {
                    if concedidoCamara && (estadoFotos == .authorized || estadoFotos == .limited) {
                        self.abrirCamaraFrontal()
                    } else {
                        self.mostrarAlerta(titulo: "Permisos", mensaje: "No diste permisos de cámara o fotos.")
                    }
                }
            }
        }
    }

    func abrirCamaraFrontal() {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = .camera
            imagePicker.cameraDevice = .front
            self.present(imagePicker, animated: true)
        } else {
            let alertaSimulador = UIAlertController(title: "Simulador", message: "No hay cámara física, saltando a Vinos...", preferredStyle: .alert)
            alertaSimulador.addAction(UIAlertAction(title: "Continuar", style: .default, handler: { _ in
                self.irAVentanaVinos()
            }))
            self.present(alertaSimulador, animated: true)
        }
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true) {
            self.irAVentanaVinos()
        }
    }

    func irAVentanaVinos() {
        let storyboard = UIStoryboard(name: "MainVinos", bundle: nil)
        if let vinosVC = storyboard.instantiateViewController(withIdentifier: "VinosWindow") as? VinosViewController {
            vinosVC.modalPresentationStyle = .fullScreen
            self.present(vinosVC, animated: true)
        }
    }
}

// MARK: - Clase para la Lista de Vinos
class VinosViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {

    @IBOutlet weak var CollectionView: UICollectionView!
    
    let nombreProducto = ["Casillero del Diablo", "Catena Zapata Malbec", "Vega Sicilia Único", "Moët & Chandon Brut", "Château Margaux", "Don Melchor", "Cloudy Bay Sauvignon", "Sassicaia Bolgheri", "Penfolds Grange", "Whispering Angel"]
    let nombresImagenes = ["casillero", "catena", "vega", "moet", "chateau", "melchor", "bay", "sasi", "grange", "angel"]
    let descripcionProductos = [
        "Casillero del Diablo: Un Cabernet Sauvignon chileno de cuerpo definido, con intensas notas a cerezas maduras, grosellas negras y un toque sutil de vainilla tostada.",
        "Catena Zapata Malbec: El alma de Argentina en una copa. Destaca por sus aromas a frutos negros, violetas y una textura sedosa con un final persistente y elegante.",
        "Vega Sicilia Único: La leyenda de la Ribera del Duero. Un vino aristocrático con gran complejidad, notas de cuero, tabaco y una fruta roja profundamente madura.",
        "Moët & Chandon Brut: El Champagne francés por excelencia. Ofrece un paladar vibrante con matices de manzana verde, cítricos y flores blancas, junto a burbujas finas.",
        "Château Margaux: La máxima expresión del Grand Cru de Burdeos. Un vino perfumado y refinado, con taninos aterciopelados y una estructura legendaria de gran guarda.",
        "Don Melchor: Cabernet de alta gama proveniente de Puente Alto. Un vino sofisticado que equilibra potencia y finura con notas de frutos del bosque y chocolate amargo.",
        "Cloudy Bay: El Sauvignon Blanc más famoso de Nueva Zelanda (NZ). Una explosión de frescura con aromas a maracuyá, lima y un carácter mineral inconfundible.",
        "Sassicaia Bolgheri: El pionero de los 'Super Toscanos' italianos. Elegancia pura con recuerdos de cedro, moras silvestres y una acidez perfectamente equilibrada.",
        "Penfolds Grange: La joya de la corona de Australia. Un Shiraz inmenso y potente, con capas de frutas oscuras, especias exóticas y un cuerpo extraordinariamente denso.",
        "Whispering Angel: El Rosado de Provence que definió un estilo. Fresco, pálido y delicado, con notas de fresas silvestres, flores blancas y un final seco muy refrescante."
    ]
    let precioProducto = ["$350", "$980", "$12,500", "$1,450", "$25,000", "$3,200", "$850", "$6,800", "$15,400", "$750"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        CollectionView.dataSource = self
        CollectionView.delegate = self
        
        // Configuración del botón salir
        let volverBtn = UIBarButtonItem(title: "Salir", style: .plain, target: self, action: #selector(cerrarApp))
        self.navigationItem.rightBarButtonItem = volverBtn
        
        // Layout del CollectionView
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 20
        layout.minimumInteritemSpacing = 15
        layout.sectionInset = UIEdgeInsets(top: 20, left: 15, bottom: 20, right: 15)
        
        let ancho = (UIScreen.main.bounds.width - 45) / 2
        layout.itemSize = CGSize(width: ancho, height: ancho * 1.6)
        
        CollectionView.collectionViewLayout = layout
        CollectionView.backgroundColor = UIColor.systemGray6
    }

    @objc func cerrarApp() {
        self.dismiss(animated: true, completion: nil)
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return nombreProducto.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        
        cell.configurarDatos(
            nombre: nombreProducto[indexPath.row],
            precio: precioProducto[indexPath.row],
            descripcion: descripcionProductos[indexPath.row],
            imagen: nombresImagenes[indexPath.row]
        )
        
        return cell
    }
}

// MARK: - Layout Extension
extension VinosViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let anchoPantalla = collectionView.frame.width
        let paddingTotal: CGFloat = 45 // 15*3
        let anchoDisponible = anchoPantalla - paddingTotal
        let anchoCelda = anchoDisponible / 2
        let altoCelda = anchoCelda * 1.7
        
        return CGSize(width: anchoCelda, height: altoCelda)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 15, left: 15, bottom: 15, right: 15)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 15
    }
}
