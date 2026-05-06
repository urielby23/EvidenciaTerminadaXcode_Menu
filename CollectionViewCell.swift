import UIKit

class CollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var imgProducto: UIImageView!
    @IBOutlet weak var labelNombreProducto: UILabel!
    @IBOutlet weak var labelDescripcionProducto: UILabel!
    @IBOutlet weak var labelPrecioProducto: UILabel!
  
    // Variable para evitar que las constraints se creen varias veces
    private var constraintsInstaladas = false

    override func awakeFromNib() {
        super.awakeFromNib()
        // No configuramos Auto Layout aquí porque awakeFromNib
        // a veces ocurre antes de saber el tamaño real de la celda.
    }

    func configurarDatos(nombre: String, precio: String, descripcion: String, imagen: String) {
        // Verificamos que los outlets existan antes de usarlos
        guard imgProducto != nil, labelNombreProducto != nil, labelPrecioProducto != nil, labelDescripcionProducto != nil else {
            print("❌ Error: Uno de los Outlets de la celda no está conectado.")
            return
        }

        // Asignar datos
        labelNombreProducto.text = nombre
        labelPrecioProducto.text = precio
        labelDescripcionProducto.text = descripcion
        
        // Cargar imagen con seguridad para evitar errores si no existe
        if let imageFile = UIImage(named: imagen) {
            imgProducto.image = imageFile
        } else {
            // Imagen por defecto si no se encuentra (puedes omitirlo si confías en tus nombres de imagen)
            imgProducto.image = UIImage(systemName: "photo")
        }

        // Configurar UI y Auto Layout solo la primera vez
        if !constraintsInstaladas {
            configurarEstiloTarjetaYTamaños() // Parte estética
            setupNuevoAutoLayoutPorCodigo()   // Parte de Auto Layout
            constraintsInstaladas = true
        }
    }

    // --- Parte 1: Estilo Estético (Tarjeta y Texto) ---
    private func configurarEstiloTarjetaYTamaños() {
        // Estilo de Tarjeta (contentView)
        // El contentView es el fondo blanco que se corta.
        contentView.backgroundColor = .white
        contentView.layer.cornerRadius = 15
        contentView.layer.masksToBounds = true // Crucial para que la imagen se corte en las esquinas
        
        // Estilo de Sombra (Se aplica a la celda 'self', no al contentView)
        // Esto crea el efecto de elevación.
        self.backgroundColor = .clear // La celda en sí debe ser transparente
        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 4)
        self.layer.shadowRadius = 6
        self.layer.shadowOpacity = 0.15
        self.layer.masksToBounds = false // Crucial para ver la sombra
        
        // Optimización de rendimiento para sombras
        self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: 15).cgPath

        // --- Configuración de aspectos de los componentes ---
        
        // Imagen: Muy importante para que se "aprecie"
        imgProducto.contentMode = .scaleAspectFill // Llena el espacio sin deformar
        imgProducto.clipsToBounds = true         // Corta lo que sobre de la imagen

        // Etiquetas
        labelNombreProducto.numberOfLines = 1 // Un nombre por línea
        labelNombreProducto.font = .systemFont(ofSize: 17, weight: .bold)
        labelNombreProducto.textColor = .label // Soporta Dark Mode automáticamente
        
        labelPrecioProducto.textColor = .systemGreen
        labelPrecioProducto.font = .systemFont(ofSize: 16, weight: .bold)
        
        labelDescripcionProducto.numberOfLines = 2 // Evita que la tarjeta crezca infinito
        labelDescripcionProducto.textColor = .secondaryLabel // Color grisáceo moderno
        labelDescripcionProducto.font = .systemFont(ofSize: 13, weight: .regular)
    }

    // --- Parte 2: El Nuevo Auto Layout (Por Código) ---
    private func setupNuevoAutoLayoutPorCodigo() {
        // Desactivamos las constraints automáticas de TODOS para tener control total
        imgProducto.translatesAutoresizingMaskIntoConstraints = false
        labelNombreProducto.translatesAutoresizingMaskIntoConstraints = false
        labelPrecioProducto.translatesAutoresizingMaskIntoConstraints = false
        labelDescripcionProducto.translatesAutoresizingMaskIntoConstraints = false

        // 1. Nos aseguramos de que el texto esté AL FRENTE.
        // El orden de addSubview importa. Primero la imagen, luego el texto.
        contentView.addSubview(imgProducto)
        contentView.addSubview(labelNombreProducto)
        contentView.addSubview(labelPrecioProducto)
        contentView.addSubview(labelDescripcionProducto)

        // 2. Activación de Constraints (Anclajes directos al contentView)
        NSLayoutConstraint.activate([
            // --- Imagen Producto ---
            // Pegada arriba, izquierda y derecha del contentView.
            imgProducto.topAnchor.constraint(equalTo: contentView.topAnchor),
            imgProducto.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            imgProducto.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            
            // --- AQUÍ ESTÁ LA SOLUCIÓN AL PROBLEMA DE LA IMAGEN ---
            // Le damos una altura fija o relativa PRIORITARIA a la imagen.
            // Para una tarjeta de 2 columnas, una altura de 150pt o 160pt suele ser ideal.
            imgProducto.heightAnchor.constraint(equalToConstant: 160),

            // --- Nombre Producto ---
            // Justo debajo de la imagen con un pequeño margen.
            labelNombreProducto.topAnchor.constraint(equalTo: imgProducto.bottomAnchor, constant: 10),
            labelNombreProducto.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            labelNombreProducto.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            // --- Precio Producto ---
            // Justo debajo del nombre.
            labelPrecioProducto.topAnchor.constraint(equalTo: labelNombreProducto.bottomAnchor, constant: 2),
            labelPrecioProducto.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            labelPrecioProducto.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            // --- Descripción Producto ---
            // Justo debajo del precio, con el anclaje inferior al contentView.
            labelDescripcionProducto.topAnchor.constraint(equalTo: labelPrecioProducto.bottomAnchor, constant: 6),
            labelDescripcionProducto.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            labelDescripcionProducto.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            
            // Anclaje inferior para "tirar" de la tarjeta hacia abajo y darle su altura total.
            labelDescripcionProducto.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -12)
        ])
    }
    
    // Esto asegura que la sombra se redibuje si la celda cambia de tamaño
    override func layoutSubviews() {
        super.layoutSubviews()
        self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: 15).cgPath
    }
}
