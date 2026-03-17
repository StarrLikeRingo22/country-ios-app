//
//  FavoriteCountry+CoreDataProperties.swift
//  COUNTRIES_ABDALLA
//
//  Created by Abdalla Abdelgadir on 2025-08-11.
//
//

import Foundation
import CoreData


extension FavoriteCountry {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<FavoriteCountry> {
        return NSFetchRequest<FavoriteCountry>(entityName: "FavoriteCountry")
    }

    @NSManaged public var name: String?
    @NSManaged public var capital: String?
    @NSManaged public var flag: String?
    @NSManaged public var cca2: String?

}

extension FavoriteCountry : Identifiable {

}
