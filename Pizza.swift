import Foundation

class Pizza {
    static var ordenesPorUsuario: [String: [String: String]] = [:]
    
    private var _tipoPizza: String = ""
    private var _condimentos: String = ""
    private var _size: String = ""
    
    var tipoPizza: String {
        get { return _tipoPizza }
        set { _tipoPizza = newValue }
    }
    
    var condimentos: String {
        get { return _condimentos }
        set { _condimentos = newValue }
    }
    
    var size: String {
        get { return _size }
        set {
            _size = newValue
        }
    }

    var precio: Double {
        switch _size.lowercased() {
        case "chica":
            return 150.0
        case "mediana":
            return 250.0
        case "grande":
            return 350.0
        default:
            return 0.0
        }
    }
