//
//  Note.swift
//  Notes
//
//  Created by vinod on 17/08/25.
//

import Foundation

struct Note : Identifiable, Hashable{
    var id  = UUID()
    let title:String
    let description:String
}
