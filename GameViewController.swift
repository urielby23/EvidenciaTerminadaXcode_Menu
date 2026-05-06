/*
 GameViewController.swift
 
 Este ViewController funciona como el menú principal del juego.
 Desde aquí el jugador selecciona la dificultad mediante un slider
 y se elige aleatoriamente el tipo de operación matemática que se usará
 al iniciar el juego.
 
 FUNCIONAMIENTO GENERAL:
 - Se muestra un slider que permite seleccionar la dificultad (1 a 100).
 - El valor del slider se refleja en un label en tiempo real.
 - Al presionar el botón de jugar, se selecciona una operación aleatoria
   (Suma, Resta, Multiplicación o División).
 
 TRANSICIÓN ENTRE VISTAS:
 - Antes de cambiar a GameViewDos, se envían:
   • La dificultad seleccionada por el usuario.
   • La operación matemática aleatoria.
 
 ELEMENTOS VISUALES:
 - Se utiliza SpriteKit para mostrar una escena de fondo (GameScene).
 - Se muestran métricas de rendimiento como FPS y número de nodos.
 - La barra de estado se oculta para una experiencia más inmersiva.
 
 Este controlador no contiene la lógica del juego,
 solo la configuración inicial antes de comenzar a jugar.
 */

import UIKit
import SpriteKit
import GameplayKit

class GameViewController: ViewControllerSalir {

    @IBOutlet weak var contadorLabel: UILabel!
    @IBOutlet weak var contadorSlider: UISlider!
    let operacionesRandom = ["Multiplicacion","Division","Suma","Resta"]
    var operacionRandom: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        contadorSlider.minimumValue = 1
        contadorSlider.maximumValue = 100
        contadorLabel.text = "1"
        
        if let view = self.view as! SKView? {
            // Load the SKScene from 'GameScene.sks'
            if let scene = SKScene(fileNamed: "GameScene") {
                // Set the scale mode to scale to fit the window
                scene.scaleMode = .aspectFill
                
                // Present the scene
                view.presentScene(scene)
            }
            
            view.ignoresSiblingOrder = true
            
            view.showsFPS = true
            view.showsNodeCount = true
        }
    }

    override var shouldAutorotate: Bool {
        return true
    }

    @IBAction func sliderValueChanged(_ sender: UISlider) {
        let valor = Int(sender.value)
        contadorLabel.text = "\(valor)"
    }
    
    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .all
        }
    }

    @IBAction func playBtnChanged(_ sender: UIButton) {
        operacionRandom = operacionesRandom.randomElement()!
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
        if let destino = segue.destination as? GameViewDos{
            destino.randomOpe = operacionRandom
            var numero: Int = 0
            numero = Int(contadorLabel.text ?? "0") ?? 0
            destino.numeroDificultad = numero
        }
    }
    override var prefersStatusBarHidden: Bool {
        return true
    }
}
