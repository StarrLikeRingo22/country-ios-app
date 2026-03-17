//
//  CountryDetailsViewController.swift
//  COUNTRIES_ABDALLA
//
//  Created by Abdalla Abdelgadir on 2025-08-11.
//

import UIKit
import MapKit
import Alamofire
import SwiftyJSON
import CoreData

class CountryDetailsViewController: UIViewController {
    var country: Country!

    @IBOutlet weak var countryNameLabel: UILabel!
    @IBOutlet weak var capitalLabel: UILabel!
    @IBOutlet weak var flagLabel: UILabel!
    @IBOutlet weak var mapView: MKMapView!

    override func viewDidLoad() {
        super.viewDidLoad()
        AF.request("https://restcountries.com/v3.1/alpha/\(country.cca2)")
            .responseData { response in
                if let data = response.data {
                    let json = JSON(data)
                    guard let item = json.array?.first else { return }
                    let name = item["name"]["common"].string ?? ""
                    let capital = item["capital"].array?.first?.string ?? "No capital"
                    let flag = item["flag"].string ?? ""
                    let lat = item["capitalInfo"]["latlng"].arrayValue.first?.doubleValue
                    let lng = item["capitalInfo"]["latlng"].arrayValue.last?.doubleValue
                    self.title = name
                    self.countryNameLabel.text = name
                    self.capitalLabel.text = capital
                    self.flagLabel.text = flag
                    if let lat = lat, let lng = lng {
                        let coord = CLLocationCoordinate2D(latitude: lat, longitude: lng)
                        let region = MKCoordinateRegion(center: coord, latitudinalMeters: 500000, longitudinalMeters: 500000)
                        self.mapView.setRegion(region, animated: false)
                        let pin = MKPointAnnotation()
                        pin.coordinate = coord
                        pin.title = capital
                        self.mapView.addAnnotation(pin)
                    }
                }
            }
    }

    @IBAction func addToFavoritesTapped(_ sender: UIButton) {
        let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
        let request: NSFetchRequest<FavoriteCountry> = FavoriteCountry.fetchRequest()
        request.predicate = NSPredicate(format: "cca2 == %@", country.cca2)
        if let existing = try? context.fetch(request), !existing.isEmpty {
            let a = UIAlertController(title: "Already Added", message: "This country is already in your favorites.", preferredStyle: .alert)
            a.addAction(UIAlertAction(title: "OK", style: .default))
            present(a, animated: true)
            return
        }
        let fav = FavoriteCountry(context: context)
        fav.name = countryNameLabel.text ?? ""
        fav.capital = capitalLabel.text ?? ""
        fav.flag = flagLabel.text ?? ""
        fav.cca2 = country.cca2
        try? context.save()
        let a = UIAlertController(title: "Added", message: "Country added to favorites.", preferredStyle: .alert)
        a.addAction(UIAlertAction(title: "OK", style: .default))
        present(a, animated: true)
    }
    

}
