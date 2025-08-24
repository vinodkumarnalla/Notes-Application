//
//  AppState.swift
//  Notes
//
//  Created by vinod on 16/08/25.
//

import Foundation

enum AppState<T>{
    case loading
    case success(T)
    case error(String)
    
}
