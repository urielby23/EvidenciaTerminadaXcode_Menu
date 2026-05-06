import UIKit

class ViewControllerProductos: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {

    @IBOutlet weak var CollectionView: UICollectionView!
    
    // MARK: - Datos
    let nombreProducto = [
        "Teléfono Xiaomi 15", "iPhone 15 Pro Max", "Samsung Galaxy S24 Ultra",
        "Google Pixel 8 Pro", "MacBook Air M3", "Laptop Dell XPS 13",
        "HP Spectre x360", "Asus ROG Zephyrus G14", "Lenovo ThinkPad X1 Carbon",
        "Microsoft Surface Laptop 5"
    ]
    
    let nombresImagenes = [
        "xiaomi", "iphone", "samsung", "google", "macbook",
        "dell", "hp", "asus", "lenovo", "microsoft"
    ]
    
    let descripcionProductos = [
        "Xiaomi 15: Flagship con procesador de última generación, cámara Leica de alta resolución y carga ultra rápida de 120W.",
        "iPhone 15 Pro Max: Pantalla Super Retina XDR, cuerpo de titanio aeroespacial y el nuevo chip A17 Pro para gaming extremo.",
        "Samsung Galaxy S24 Ultra: Integración total con Galaxy AI, marco de titanio y S-Pen incorporado para máxima productividad.",
        "Google Pixel 8 Pro: La mejor experiencia de Android puro con funciones exclusivas de IA en fotografía y edición de video.",
        "MacBook Air M3: Diseño ultrafino sin ventilador, batería de hasta 18 horas y el potente chip M3 para tareas creativas.",
        "Dell XPS 13: La laptop compacta premium por excelencia, con pantalla InfinityEdge 4K y acabados en aluminio mecanizado.",
        "HP Spectre x360: Laptop 2 en 1 convertible con pantalla OLED táctil, ideal para diseño gráfico y uso versátil.",
        "Asus ROG Zephyrus G14: Potencia gaming en formato portátil con tarjeta gráfica NVIDIA RTX y pantalla de alta tasa de refresco.",
        "Lenovo ThinkPad X1 Carbon: Durabilidad de grado militar, teclado legendario y funciones de seguridad avanzadas para empresas.",
        "Surface Laptop 5: Elegancia minimalista de Microsoft con pantalla PixelSense táctil y optimización perfecta para Windows 11."
    ]
    
    let precioProducto = [
        "$16,499.00 MXN", "$28,999.00 MXN", "$30,499.00 MXN", "$22,999.00 MXN",
        "$22,999.00 MXN", "$25,499.00 MXN", "$27,800.00 MXN", "$34,999.00 MXN",
        "$31,200.00 MXN", "$21,500.00 MXN"
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Conexión de delegados
        CollectionView.dataSource = self
        CollectionView.delegate = self
        
        // Toque extra: Ajustar el fondo para que resalte la colección
        CollectionView.backgroundColor = .systemGroupedBackground
        
        // 1. Conexión de delegados (Esto ya lo tienes)
            CollectionView.dataSource = self
            CollectionView.delegate = self
            CollectionView.backgroundColor = .systemGroupedBackground
            
            // 2. NUEVO: Agregar el botón de Salir en la parte superior derecha
            let salirBtn = UIBarButtonItem(title: "Salir", style: .plain, target: self, action: #selector(cerrarVentana))
            self.navigationItem.rightBarButtonItem = salirBtn
            
            // 3. NUEVO: Título para la barra superior
            self.title = "Catálogo de Tecnología"
    }
    
    @objc func cerrarVentana() {
        // Cierra la pantalla actual y regresa al menú de botones
        self.dismiss(animated: true, completion: nil)
    }

    // MARK: - CollectionView DataSource
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return nombreProducto.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! CollectionViewCell
        
        // Asignación de datos
        cell.labelNombreProducto.text = nombreProducto[indexPath.row]
        cell.labelDescripcionProducto.text = descripcionProductos[indexPath.row]
        cell.labelPrecioProducto.text = precioProducto[indexPath.row]
        cell.imgProducto.image = UIImage(named: nombresImagenes[indexPath.row])
        
        return cell
    }

    }
