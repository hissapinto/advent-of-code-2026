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
    "03": Dia03.run,
    "04": Dia04.run,
    "05": Dia05.run,
]

let escolhido = "05"

guard let rodar = dias[escolhido] else {
    print("Dia \(escolhido) não existe. Opções: \(dias.keys.sorted().joined(separator: ", "))")
    exit(1)
}

rodar()
