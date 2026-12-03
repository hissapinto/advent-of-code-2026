//
//  0112.swift
//  MyTool
//
//  Created by Isabela Hissa Pinto on 02/12/26.
//

import Foundation

enum Dia01 {
    static func run() {
        // Uso: swift formatar.swift numeros.txt
        let inputTexto: String

        print("Cole os números do desafio aqui e aperte Ctrl+D depois.")

        var linhas: [String] = []
        while let linha = readLine() { linhas.append(linha) }
        inputTexto = linhas.joined(separator: "\n")

        // Tranforma em uma lista de Ints
        let input: [Int] = inputTexto
            .split(whereSeparator: { $0.isWhitespace || $0 == "," })
            .compactMap { Int($0) }

        // Acumula as contagens dos números
        var dict: [Int: Int] = [:] // K: num | V: qtd
        var mostCommon: [Int] = [0, 0, 0]

        for num in input {
            dict[num, default: 0] += 1
            let qtd = dict[num, default: 0]
            
            insertIfBigger(num: num, qtd: qtd)
        }

        func insertIfBigger(num: Int, qtd: Int) {
            let pos = verifyIfOnList(num: num)
            let whre = verifyIfBigger(qtd: qtd)
            
            if pos == -1 && whre != -1 { //nao ta na lista e entra
                insertAndMoveOnePosition(position: whre, num: num)
            } else if pos != 1 && whre != -1 { //já está na lista e sobe de posiçao
                (mostCommon[whre], mostCommon[whre + 1]) = (mostCommon[whre + 1], mostCommon[whre])
            }
        }

        func verifyIfOnList(num: Int) -> Int {
            for i in 0..<mostCommon.count {
                if mostCommon[i] == num { return i }
            }
            return -1
        }

        func verifyIfBigger(qtd: Int) -> Int {
            switch qtd {
            case (dict[mostCommon[0], default: 0])...:
                return 0
            case (dict[mostCommon[1], default: 0])...:
                return 1
            case (dict[mostCommon[2], default: 0])...:
                return 2
            default:
                return -1
            }
        }

        func insertAndMoveOnePosition(position: Int, num: Int) {
            for i in ((position + 1)..<mostCommon.count).reversed() {
                mostCommon[i] = mostCommon[i-1]
            }
            mostCommon[position] = num
        }

        print("Números mais comuns: \(mostCommon[0]), \(mostCommon[1]), \(mostCommon[2])")
        print("Multiplicação: \(mostCommon.reduce(1) {$0 * $1})")
        
        //MARK: -  Parte 2
        
        /// opcao com Ordenação -> menores numeros
        let dictSorted = dict.sorted { $0.value < $1.value }
        let leastCommon = dictSorted.prefix(3).map { $0.key }

        print("Números menos comuns: \(leastCommon[0]), \(leastCommon[1]), \(leastCommon[2])")
        print("Multiplicação: \(leastCommon.reduce(1) {$0 * $1})")

    }
}
