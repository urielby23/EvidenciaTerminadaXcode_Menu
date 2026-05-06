class Login {
    static let shared = Login()
    
    // Diccionario: [NombreDeUsuario: Contrase–a]
    private var users: [String: String] = [:]
    
    func guardarUsuario(username: String, password: String) -> Bool {
        // Si el usuario ya existe, no lo sobreescribimos
        if users[username] != nil {
            return false
        }
        users[username] = password
        print("Usuario registrado: \(username)") // Debug
        return true
    }
    
    func login(username: String, password: String) -> Bool {
        // Buscamos si el usuario existe y si la contrase–a coincide
        return users[username] == password
    }
}
