//
//  ViewController.swift
//  MenuApps
//
//  Created by laclavees12345 on 23/04/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func btnJugadores(_ sender: Any) {
        let storyboard = UIStoryboard(name: "MainJugadores", bundle: nil)
        
        if let vcJugadores = storyboard.instantiateViewController(withIdentifier: "ViewControllerJugadores") as? ViewControllerJugadores {
            
            // CREAMOS un Navigation Controller y metemos el de Jugadores adentro
            let navController = UINavigationController(rootViewController: vcJugadores)
            
            // Ahora el que es Full Screen es el Navigation Controller
            navController.modalPresentationStyle = .fullScreen
            
            self.present(navController, animated: true, completion: nil)
        }
    }
    @IBAction func btnProductos(_ sender: Any) {
        let storyboard = UIStoryboard(name: "MainProductos", bundle: nil)
        
        if let vcProductos = storyboard.instantiateViewController(withIdentifier: "ViewControllerProductos") as? ViewControllerProductos {
            
            // CREAMOS un Navigation Controller y metemos el de Jugadores adentro
            let navController = UINavigationController(rootViewController: vcProductos)
            
            // Ahora el que es Full Screen es el Navigation Controller
            navController.modalPresentationStyle = .fullScreen
            
            self.present(navController, animated: true, completion: nil)
        }
    }
    @IBAction func btnVinos(_ sender: Any) {
        let storyboard = UIStoryboard(name: "MainVinos", bundle: nil)
        
        if let vcVinos = storyboard.instantiateViewController(withIdentifier: "Inicio") as? ViewControllerVinos {
            
            // CREAMOS un Navigation Controller y metemos el de Jugadores adentro
            let navController = UINavigationController(rootViewController: vcVinos)
            
            // Ahora el que es Full Screen es el Navigation Controller
            navController.modalPresentationStyle = .fullScreen
            
            self.present(navController, animated: true, completion: nil)
        }
    }
    @IBAction func btnPizza(_ sender: Any) {
        let storyboard = UIStoryboard(name: "PizzaMain", bundle: nil)
        let loginVC = storyboard.instantiateViewController(withIdentifier: "LoginVentana")
        present(loginVC, animated: true)
    }
    
    @IBAction func btnLogin(_ sender: Any) {
        let storyboard = UIStoryboard(name: "LoginMain", bundle: nil)
            let loginVC = storyboard.instantiateViewController(withIdentifier: "Login")
            loginVC.modalPresentationStyle = .fullScreen
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first {
                window.rootViewController = loginVC
                UIView.transition(with: window,
                                  duration: 0.3,
                                  options: .transitionCrossDissolve,
                                  animations: nil,
                                  completion: nil)
            }
    }
    
    @IBAction func btnTareas(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main3", bundle: nil)
        if let vc = storyboard.instantiateInitialViewController() {
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
        }
    }
    
    @IBAction func btnJuegoOpe(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main2", bundle: nil) // Cambia por el nombre de tu storyboard
        if let vc = storyboard.instantiateInitialViewController() {
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
        }
    }
    @IBAction func btnControles(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main1", bundle: nil) // Cambia por tu storyboard
        if let vc = storyboard.instantiateInitialViewController() {
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
        }
    }
    @IBAction func btnDatos(_ sender: Any) {
        let storyboard = UIStoryboard(name: "Main0", bundle: nil) // Cambia por tu storyboard
        if let vc = storyboard.instantiateInitialViewController() {
            vc.modalPresentationStyle = .fullScreen
            self.present(vc, animated: true)
        }
    }
}

