import Foundation

class Jugador {
    
    // MARK: - Portero
    func mostrarJorgeCampos() -> (info: String, imagen: String) {
        let texto = """
        --- JORGE CAMPOS (1999) ---
        Número: 1
        Posición: Portero
        Edad: 32 años
        Info: Titular en la final y líder vocal del equipo. El "Brody" aporta confianza total.
        """
        return (texto, "jorge2.jpeg")
    }
    
    // MARK: - Defensas
    func mostrarClaudioSuarez() -> (info: String, imagen: String) {
        let texto = """
        --- CLAUDIO SUÁREZ (1999) ---
        Número: 2
        Posición: Defensa Central
        Edad: 30 años
        Info: El "Emperador". Jefe de la defensa, jerarquía pura y excelente juego aéreo.
        """
        return (texto, "claudio1.jpeg")
    }
    
    func mostrarSalvadorCarmona() -> (info: String, imagen: String) {
        let texto = """
        --- SALVADOR CARMONA (1999) ---
        Número: 18
        Posición: Lateral
        Edad: 23 años
        Info: Muy constante por la banda, gran capacidad de recorrido defensivo y ofensivo.
        """
        return (texto, "salvador3.jpeg")
    }
    
    func mostrarDuilioDavino() -> (info: String, imagen: String) {
        let texto = """
        --- DUILIO DAVINO (1999) ---
        Número: 4
        Posición: Defensa Central
        Edad: 23 años
        Info: Central titular con gran lectura de juego y elegancia en la marca.
        """
        return (texto, "duilioDavini4.jpeg")
    }
    
    // MARK: - Mediocampo
    func mostrarPavelPardo() -> (info: String, imagen: String) {
        let texto = """
        --- PÁVEL PARDO (1999) ---
        Número: 13
        Posición: Mediocentro
        Edad: 22 años
        Info: El equilibrio y recuperación. Dueño de una pegada privilegiada.
        """
        return (texto, "pavel5.jpeg")
    }
    
    func mostrarGarciaAspe() -> (info: String, imagen: String) {
        let texto = """
        --- ALBERTO GARCÍA ASPE (1999) ---
        Número: 8
        Posición: Mediocampista
        Edad: 32 años
        Info: Experiencia y control total del ritmo de juego. Gran capitán.
        """
        return (texto, "alberto6.jpeg")
    }
    
    func mostrarJesusArellano() -> (info: String, imagen: String) {
        let texto = """
        --- JESÚS ARELLANO (1999) ---
        Número: 7
        Posición: Volante
        Edad: 26 años
        Info: El "Cabrito". Desborde explosivo por la banda y habilidad individual.
        """
        return (texto, "jesusare7.jpeg")
    }
    
    // MARK: - Ataque
    func mostrarCuauhtemocBlanco() -> (info: String, imagen: String) {
        let texto = """
        --- CUAUHTÉMOC BLANCO (1999) ---
        Número: 10
        Posición: Delantero / Extremo
        Edad: 26 años
        Info: La gran estrella del torneo. Magia pura y autor del gol del triunfo en la final.
        """
        return (texto, "cuautemoc8.jpeg")
    }
    
    func mostrarLuisHernandez() -> (info: String, imagen: String) {
        let texto = """
        --- LUIS HERNÁNDEZ (1999) ---
        Número: 15
        Posición: Delantero
        Edad: 30 años
        Info: El "Matador". Goleador clave con gran instinto dentro del área.
        """
        return (texto, "luishernandez9.jpeg")
    }
    
    func mostrarJoseManuelAbundis() -> (info: String, imagen: String) {
        let texto = """
        --- JOSÉ MANUEL ABUNDIS (1999) ---
        Número: 9
        Posición: Delantero
        Edad: 25 años
        Info: El acompañante ideal en el ataque, potente y con buen remate.
        """
        return (texto, "josemanuelabundis10.jpeg")
    }
}
