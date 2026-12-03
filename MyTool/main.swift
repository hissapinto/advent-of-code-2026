//
//  0112.swift
//  MyTool
//
//  Created by Isabela Hissa Pinto on 02/12/26.
//

import Foundation

let dias: [String: () -> Void] = [
    "01": Dia01.run,
    "02": Dia02.run,
]

let escolhido = "02"

guard let rodar = dias[escolhido] else {
    print("Dia \(escolhido) não existe. Opções: \(dias.keys.sorted().joined(separator: ", "))")
    exit(1)
}

rodar()
