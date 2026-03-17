//
//  CountriesTableViewController.swift
//  COUNTRIES_ABDALLA
//
//  Created by Abdalla Abdelgadir on 2025-08-11.
//
import UIKit
import Alamofire
import SwiftyJSON

class CountriesTableViewController: UITableViewController {
    
    var countries: [Country] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        AF.request("https://restcountries.com/v3.1/all?status=true&fields=name,cca2,region,flag")
            .responseData { response in
                if let data = response.data {
                    let json = JSON(data)

                    guard let list = json.array else { return }

                    self.countries.removeAll()
                    for item in list {
                        let name  = item["name"]["common"].string ?? ""
                        let region = item["region"].string ?? ""
                        let cca2  = item["cca2"].string ?? ""
                        let flag  = item["flag"].string ?? ""
                        self.countries.append(Country(name: name, region: region, cca2: cca2, flag: flag))
                    }

                    DispatchQueue.main.async {
                        self.tableView.reloadData()
                    }
                }
            }

    }
     override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "countryCell", for: indexPath)
         let country = countries[indexPath.row]
         cell.textLabel?.text = "\(country.flag) \(country.name)"
         cell.detailTextLabel?.text = country.region
         return cell
     }

     override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
         return countries.count
     }
    
     override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
         if segue.identifier == "showCountryDetails",
            let destVC = segue.destination as? CountryDetailsViewController,
            let indexPath = tableView.indexPathForSelectedRow {
             destVC.country = countries[indexPath.row]
         }
     }
}
