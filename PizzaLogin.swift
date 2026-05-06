class PizzaLogin {
    static var usuariosRegistrados: [String: String] = [:]
    // Agregamos esta variable para recordar quiŽn inici— sesi—n
    static var usuarioSesionActual: String = ""
    
    var usuario: String = ""
    var contrasena: String = ""
    
    func verificarCredenciales() -> (existe: Bool, mensaje: String) {
        if usuario.isEmpty || contrasena.isEmpty {
            return (false, "Por favor, rellena todos los campos.")
        }
        
        if let passwordGuardada = PizzaLogin.usuariosRegistrados[usuario] {
            if passwordGuardada == contrasena {
                PizzaLogin.usuarioSesionActual = usuario
                return (true, "ÁBienvenido, \(usuario)!")
            } else {
                return (false, "Contrase–a incorrecta.")
            }
        } else {
            return (false, "No hay un usuario registrado con ese nombre.")
        }
    }

}
