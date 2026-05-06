import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var txtUserSing: UITextField!
    @IBOutlet weak var txtPasswordSing: UITextField!
    @IBOutlet weak var txtContrasena: UITextField!
    @IBOutlet weak var labelCrearCuenta: UILabel!
    @IBOutlet weak var txtUduario: UITextField!
    @IBOutlet weak var txtPasswordSingConfirm: UITextField!
    @IBOutlet weak var labelCuentaCreada: UILabel!

    let loginManager = Login.shared

    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupLabelButton()
        setupLabelCuentaCreada()
        
        self.navigationItem.setHidesBackButton(true, animated: false)
        
        loginManager.guardarUsuario(username: "admin", password: "1234")
    }
    
    func setupLabelCuentaCreada() {
        
        if let label = labelCuentaCreada {
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelCuentaCreadaTapped))
            
            label.isUserInteractionEnabled = true
            
            label.addGestureRecognizer(tapGesture)
            
            print("Configuraci—n de labelCuentaCreada exitosa")
            
        } else {
            
            print("Error: labelCuentaCreada es nil. Revisa la conexi—n en el Storyboard.")
        }
    }
    
    @objc func labelCuentaCreadaTapped() {
        
        let storyboard = UIStoryboard(name: "LoginMain", bundle: nil)
        
        if let signUpVC = storyboard.instantiateViewController(withIdentifier: "Login") as? UIViewController {
            
            if let nav = navigationController {
                nav.pushViewController(signUpVC, animated: true)
            } else {
                present(signUpVC, animated: true)
            }
            
        } else {
            print("Error: No se encontr— el Storyboard ID 'Home'")
        }
    }

    func setupLabelButton() {
        
        if let label = labelCrearCuenta {
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelTapped))
            
            label.isUserInteractionEnabled = true
            
            label.addGestureRecognizer(tapGesture)
            
            print("Configuraci—n de label exitosa")
            
        } else {
            
            print("Error: labelCrearCuenta es nil. Revisa la conexi—n en el Storyboard.")
        }
    }

    @IBAction func btnSignUp(_ sender: Any) {
        guard let username = txtUserSing.text, !username.isEmpty,
              let password = txtPasswordSing.text, !password.isEmpty,
              let confirmPassword = txtPasswordSingConfirm.text, !confirmPassword.isEmpty else {
            
            mostrarAlerta(titulo: "Error", mensaje: "Completa todos los campos de registro")
            return
        }

        if password != confirmPassword {
            mostrarAlerta(titulo: "Error", mensaje: "Las contrase–as no coinciden")
            return
        }

        let exito = loginManager.guardarUsuario(username: username, password: password)
        
        if exito {
            let storyboard = UIStoryboard(name: "LoginMain", bundle: nil)
            let nextVC = storyboard.instantiateViewController(withIdentifier: "Home")
            navigationController?.pushViewController(nextVC, animated: true)
        } else {
            mostrarAlerta(titulo: "Error", mensaje: "Este usuario ya existe")
        }
    }

    func mostrarAlerta(titulo: String, mensaje: String) {
        let alert = UIAlertController(title: titulo, message: mensaje, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @IBAction func btnLoginsote(_ sender: Any) {
            guard let username = txtUduario.text, !username.isEmpty,
                  let password = txtContrasena.text, !password.isEmpty else {
                
                mostrarAlerta(titulo: "Atenci—n", mensaje: "Por favor, ingresa tu usuario y contrase–a.")
                return
            }

            if loginManager.login(username: username, password: password) {
                
                print(" Acceso concedido para: \(username)")
                let storyboard = UIStoryboard(name: "LoginMain", bundle: nil)
                let homeVC = storyboard.instantiateViewController(withIdentifier: "Home")
                if let nav = navigationController {
                    nav.pushViewController(homeVC, animated: true)
                } else {
                    homeVC.modalPresentationStyle = .fullScreen
                    present(homeVC, animated: true, completion: nil)
                }
                
            } else {
                print("Error: Datos incorrectos")
                mostrarAlerta(titulo: "Error de Login", mensaje: "El usuario o la contrase–a no son correctos.")
            }
        }

    
    @objc func labelTapped() {
        
        let storyboard = UIStoryboard(name: "LoginMain", bundle: nil)
        
        if let signUpVC = storyboard.instantiateViewController(withIdentifier: "SignUp") as? UIViewController {
            
            if let nav = navigationController {
                nav.pushViewController(signUpVC, animated: true)
            } else {
                present(signUpVC, animated: true)
            }
            
        } else {
            print("Error: No se encontr— el Storyboard ID 'SignUp'")
        }
    }
    @IBAction func brnSalir(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let loginVC = storyboard.instantiateViewController(withIdentifier: "Menu")

        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            
            UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {
                window.rootViewController = loginVC
            }, completion: nil)
        }
        
    }
}

