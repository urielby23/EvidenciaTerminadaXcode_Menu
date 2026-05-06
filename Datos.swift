class Datos {
    var telefono: String = ""
    static var metodoGlobal: String = ""
    var numTarjeta: String = ""
    var metodoPago: String = ""
    var calle: String = ""
    var referencias: String = ""
    
    func mostrarResumen() -> String {
            return "Pago con \(Datos.metodoGlobal) en \(calle). Ref: \(referencias)"
        }
}
