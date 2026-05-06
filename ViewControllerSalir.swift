//
//  BaseViewController.swift
//  Menu Actividades
//
//  Created by laclavees12345
//

import UIKit

class ViewControllerSalir: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        addSalirButton()
    }

    func addSalirButton() {
        let salirButton = UIButton(type: .system)
        salirButton.setTitle("Salir", for: .normal)
        salirButton.backgroundColor = UIColor.red.withAlphaComponent(0.8)
        salirButton.setTitleColor(.white, for: .normal)
        salirButton.layer.cornerRadius = 10
        salirButton.translatesAutoresizingMaskIntoConstraints = false
        salirButton.addTarget(self, action: #selector(salirTapped), for: .touchUpInside)

        view.addSubview(salirButton)

        NSLayoutConstraint.activate([
            salirButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            salirButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 10),
            salirButton.widthAnchor.constraint(equalToConstant: 80),
            salirButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }

    @objc func salirTapped() {
        dismiss(animated: true, completion: nil)
    }
}
