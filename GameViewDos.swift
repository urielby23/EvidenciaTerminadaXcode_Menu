/*
 GameViewDos.swift
 
 Este ViewController maneja la lógica principal de un juego matemático.
 El jugador debe resolver operaciones aritméticas (Suma, Resta, Multiplicación y División)
 seleccionando la respuesta correcta entre tres botones.
 
 FUNCIONAMIENTO GENERAL:
 - Se recibe desde la vista anterior la dificultad y una operación inicial.
 - Según la dificultad, se generan números aleatorios adecuados.
 - Se calcula la respuesta correcta y se generan dos respuestas incorrectas.
 - Las respuestas se colocan aleatoriamente en tres botones.
 
 MECÁNICA DEL JUEGO:
 - El jugador tiene un máximo de 3 vidas.
 - Cada respuesta correcta incrementa el progreso.
 - Al alcanzar 6 respuestas correctas, el jugador gana.
 - Si pierde todas las vidas, el juego termina (Game Over).
 
 ELEMENTOS VISUALES:
 - Se muestra la operación actual en pantalla.
 - Se actualiza una barra de progreso con las respuestas correctas.
 - Se muestran las vidas restantes.
 - Se usan animaciones de color para indicar respuestas correctas o incorrectas.
 
 Además, se integra SpriteKit para mostrar información de rendimiento
 (FPS y número de nodos) dentro de la vista.
 */

import UIKit
import SpriteKit

class GameViewDos: UIViewController {
    var randomOpe: String?
    var numeroDificultad: Int?
    
    @IBOutlet weak var btnUnoResultado: UIButton!
    @IBOutlet weak var btnTresResultado: UIButton!
    @IBOutlet weak var labelImprimirOpera: UILabel!
    @IBOutlet weak var progressCorrectas: UIProgressView!
    @IBOutlet weak var btnDosResultado: UIButton!
    @IBOutlet weak var labelChanged: UILabel!
    @IBOutlet weak var labeDificultad: UILabel!
    @IBOutlet weak var contadorVida: UILabel!
    
    // Variables del juego
    var vidas: Int = 0
    var correctas: Int = 0
    var respuestaCorrecta: Int = 0
    var num1: Int = 0
    var num2: Int = 0
    let operacionesPosibles = ["Multiplicacion", "Division", "Suma", "Resta"]
    var operacionActual: String = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if let view = self.view as? SKView {
            let scene = SKScene(size: view.bounds.size)
            scene.scaleMode = .aspectFill
            view.presentScene(scene)
            view.showsFPS = true
            view.showsNodeCount = true
        }
        
        progressCorrectas.progress = 0.0
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        // usar la operación inicial que viene del view 1
        operacionActual = randomOpe ?? "Suma"
        labelChanged.text = operacionActual
        labeDificultad.text = "DIFICULTAD: \(numeroDificultad ?? 0)"
        contadorVida.text = "Vidas: \(vidas)"
        
        // generar primera operación
        generarOperacion()
    }
    
    func generarOperacion() {
        guard let dificultad = numeroDificultad else { return }
        
        // generar números según la dificultad
        switch dificultad {
        case 1...20:
            num1 = Int.random(in: 1...10)
            num2 = Int.random(in: 1...10)
        case 21...40:
            num1 = Int.random(in: 10...30)
            num2 = Int.random(in: 1...15)
        case 41...60:
            num1 = Int.random(in: 20...50)
            num2 = Int.random(in: 5...20)
        case 61...80:
            num1 = Int.random(in: 30...100)
            num2 = Int.random(in: 10...30)
        default: // 81-100
            num1 = Int.random(in: 50...200)
            num2 = Int.random(in: 10...50)
        }
        
        // calcular respuesta según la operación actual
        switch operacionActual {
        case "Suma":
            respuestaCorrecta = num1 + num2
            labelImprimirOpera.text = "\(num1) + \(num2) = ?"
            
        case "Resta":
            // asegurar que el resultado no sea negativo
            if num1 < num2 {
                let temp = num1
                num1 = num2
                num2 = temp
            }
            respuestaCorrecta = num1 - num2
            labelImprimirOpera.text = "\(num1) - \(num2) = ?"
            
        case "Multiplicacion":
            // para multiplicación, usar números más pequeños
            num1 = Int.random(in: 2...min(15, dificultad/5 + 5))
            num2 = Int.random(in: 2...min(15, dificultad/5 + 5))
            respuestaCorrecta = num1 * num2
            labelImprimirOpera.text = "\(num1) × \(num2) = ?"
            
        case "Division":
            // para división, asegurar que sea exacta
            num2 = Int.random(in: 2...min(12, dificultad/8 + 3))
            let cociente = Int.random(in: 2...min(20, dificultad/4 + 5))
            num1 = num2 * cociente
            respuestaCorrecta = cociente
            labelImprimirOpera.text = "\(num1) ÷ \(num2) = ?"
            
        default:
            respuestaCorrecta = 0
        }
        
        // generar respuestas incorrectas y colocarlas aleatoriamente
        configurarBotones()
    }
    
    func configurarBotones() {
        // generar dos respuestas incorrectas
        var respuestasIncorrectas: [Int] = []
        
        while respuestasIncorrectas.count < 2 {
            let variacion = Int.random(in: 1...10)
            let incorrecta = Bool.random() ? respuestaCorrecta + variacion : respuestaCorrecta - variacion
            
            // evitar respuestas negativas y duplicados
            if incorrecta > 0 && incorrecta != respuestaCorrecta && !respuestasIncorrectas.contains(incorrecta) {
                respuestasIncorrectas.append(incorrecta)
            }
        }
        
        // crear array con todas las respuestas
        var todasRespuestas = respuestasIncorrectas + [respuestaCorrecta]
        todasRespuestas.shuffle()
        
        // asignar respuestas a los botones
        btnUnoResultado.setTitle("\(todasRespuestas[0])", for: .normal)
        btnDosResultado.setTitle("\(todasRespuestas[1])", for: .normal)
        btnTresResultado.setTitle("\(todasRespuestas[2])", for: .normal)
        
        // guardar tags para identificar la respuesta correcta
        btnUnoResultado.tag = todasRespuestas[0] == respuestaCorrecta ? 1 : 0
        btnDosResultado.tag = todasRespuestas[1] == respuestaCorrecta ? 1 : 0
        btnTresResultado.tag = todasRespuestas[2] == respuestaCorrecta ? 1 : 0
    }
    
    func verificarRespuesta(boton: UIButton) {
        if boton.tag == 1 {
            // respuesta correcta
            correctas += 1
            progressCorrectas.progress = Float(correctas) / 6.0
            
            // animación de botón correcto
            boton.backgroundColor = .systemGreen
            
            if correctas >= 6 {
                // ganó el juego
                mostrarAlertaVictoria()
            } else {
                // cambiar a una operación aleatoria diferente
                operacionActual = operacionesPosibles.randomElement() ?? "Suma"
                labelChanged.text = operacionActual

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    boton.backgroundColor = .systemBlue
                    self.generarOperacion()
                }
            }
        } else {
            // respuesta incorrecta
            vidas += 1
            contadorVida.text = "Vidas: \(vidas)"
            
            // animación de botón incorrecto
            boton.backgroundColor = .systemRed
            
            if vidas >= 3 {
                // perdió el juego - mostrar alerta y regresar al view 1
                mostrarAlertaDerrota()
            } else {
                // continuar jugando con la misma operación
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    boton.backgroundColor = .systemBlue
                    self.generarOperacion()
                }
            }
        }
    }
    
    func mostrarAlertaDerrota() {
        let alerta = UIAlertController(
            title: "Game Over",
            message: "Has perdido todas tus vidas. ¡Inténtalo de nuevo!",
            preferredStyle: .alert
        )
        
        alerta.addAction(UIAlertAction(title: "Volver al menú", style: .default) { _ in
            self.dismiss(animated: true, completion: nil)
        })
        
        present(alerta, animated: true)
    }
    
    func mostrarAlertaVictoria() {
        let alerta = UIAlertController(
            title: "¡Felicidades!",
            message: "¡Has ganado el juego! Completaste 6 respuestas correctas.",
            preferredStyle: .alert
        )
        
        alerta.addAction(UIAlertAction(title: "Volver al menú", style: .default) { _ in
            self.dismiss(animated: true, completion: nil)
        })
        
        alerta.addAction(UIAlertAction(title: "Jugar de nuevo", style: .default) { _ in
            self.reiniciarJuego()
        })
        
        present(alerta, animated: true)
    }
    
    func reiniciarJuego() {
        vidas = 0
        correctas = 0
        contadorVida.text = "Vidas: 0"
        progressCorrectas.progress = 0.0
        // Generar nueva operación aleatoria al reiniciar
        operacionActual = operacionesPosibles.randomElement() ?? "Suma"
        labelChanged.text = operacionActual
        generarOperacion()
    }
    
    @IBAction func btnUnoRespuesta(_ sender: UIButton) {
        verificarRespuesta(boton: sender)
    }
    
    @IBAction func btnDosRespuesta(_ sender: UIButton) {
        verificarRespuesta(boton: sender)
    }
    
    @IBAction func btnTresRespuesta(_ sender: UIButton) {
        verificarRespuesta(boton: sender)
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
}
