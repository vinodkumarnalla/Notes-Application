//
//  BaseUseCase.swift
//  Notes
//
//  Created by vinod on 17/08/25.
//

import Foundation
class BaseUseCase<Input, Output> {
    func execute(_ input: Input) -> Output {
        fatalError("Subclasses must override `execute(_:)`")
    }
}
