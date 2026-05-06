import UIKit
import CoreImage

class ViewController2App: ViewControllerSalir, UIImagePickerControllerDelegate, UINavigationControllerDelegate {

    @IBOutlet weak var ageSlider: UISlider!
    @IBOutlet weak var colorSlider: UISlider!
    @IBOutlet weak var sliderOpacity: UISlider!
    @IBOutlet weak var labelContador: UILabel!
    @IBOutlet weak var imageOpacity: UIImageView!
    @IBOutlet weak var cargarImg: UIButton!
    
    let context = CIContext()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        colorSlider.minimumValue = 0.0
        colorSlider.maximumValue = 1.0
        colorSlider.value = 0.0
        
        view.backgroundColor = UIColor.black
        
        sliderOpacity.minimumValue = 0.0
        sliderOpacity.maximumValue = 1.0
        sliderOpacity.value = 1.0
        imageOpacity.alpha = CGFloat(sliderOpacity.value)
        
        ageSlider.minimumValue = 0.0
        ageSlider.maximumValue = 1.0
        ageSlider.value = 0.0
        
        labelContador.text = "0"
    }
    
    @IBAction func opacity(_ sender: UISlider) {
        imageOpacity.alpha = CGFloat(sender.value)
    }
    
    @IBAction func cargarImagenMet(_ sender: Any) {
        let picker = UIImagePickerController()
        picker.sourceType = .photoLibrary
        picker.delegate = self
        present(picker, animated: true)
    }
    
    func imagePickerController(_ picker: UIImagePickerController,
                               didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {

        if let image = info[.originalImage] as? UIImage {
            imageOpacity.image = image
        }
        picker.dismiss(animated: true)
    }
    
    @IBAction func sliderValueChanged(_ sender: UISlider) {
        let value = sender.value
        
        let colors: [UIColor] = [
            .systemRed,
            .systemOrange,
            .systemYellow,
            .systemGreen,
            .systemBlue,
            .systemIndigo,
            .systemPurple
        ]
        
        let index = Int(value * Float(colors.count - 1))
        view.backgroundColor = colors[index]
    }
    
    @IBAction func ageSliderChanged(_ sender: UISlider) {
        
        let edad = Int(sender.value * 100)
        labelContador.text = "\(edad)"
    }

}

