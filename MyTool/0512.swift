//
//  0512.swift
//  MyTool
//
//  Created by Isabela Hissa Pinto on 07/12/26.
//

import Foundation

enum Dia05 {
    
    static func run() {
        let input = ["*9", "0->3", "/3", "*5", "5", "oct", "1->9", "9", "bksp"]
        
        func apertaBotoes() -> Int {
            var resp:[Int] = []
            
            // for do lado de fora
            func apertaBotoesRec(num: Int, max: Int) -> [Int] {
                if max >= 3 { return [num] }
                
                var novoNums:[Int] = []
                for i in 0..<input.count {
                    let novoNum = calcula(num: num, botao: input[i])
                    novoNums.append(contentsOf: apertaBotoesRec(num: novoNum, max: max + 1))
                }
                
                return novoNums
            }
            
            resp.append(contentsOf: apertaBotoesRec(num: 0, max: 0))
            
            let set = Set(resp)
            return set.reduce(0, +)
        }
        
        func calcula(num: Int, botao: String) -> Int {
            if botao.count == 1 { return num * 10 + (Int(botao) ?? 0)} // Aperta só um num
            
            let array = Array(botao)
            let primeiroChar = array[0]
            
            switch primeiroChar {
            case "*": // multiplica
                return num * (array[1].wholeNumberValue ?? 0)
            case "/": // divide
                return num / (array[1].wholeNumberValue ?? 0)
            case "o": // octal
                let octal = String(num, radix: 8)
                return Int(octal) ?? 0
            case "b": //remove ultimo digito
                return num / 10
            default: // Substitui um digito por outro
                let terceiroChar = array[3]
                return trocaDigito(num: num, antes: primeiroChar, depois: terceiroChar)
            }
        }
        
        func trocaDigito(num: Int, antes: Character, depois: Character) -> Int {
            let antes = antes.wholeNumberValue ?? 0
            let depois = depois.wholeNumberValue ?? 0
            
            if num == 0 && antes == 0 { return depois }
            
            var num = num
            var numArray:[Int] = []
            
            // Tranforma num array com os digitos invertidos
            while num > 0 {
                let n = num % 10
                numArray.append(n)
                num = num / 10
            }
            
            // Troca o digito antes pelo depois
            for (i, n) in numArray.enumerated() {
                if n == antes { numArray[i] = depois }
            }
            
            // tranforma o array de volta em numero
            var novoNum = 0
            
            for (i, n) in numArray.enumerated() {
                novoNum += Int(pow(Double(10), Double(i))) * n
            }
            return novoNum
        }
        
        print(apertaBotoes())
        
        //MARK: - Parte 2
        
        print("\nParte 2")
        
        func apertaBotoes2() -> Int {
            var resp:[Int] = []
            var vistos = Set<Int>()
            
            // for do lado de fora
            func apertaBotoesRec(num: Int)  {
                if num >= 9999 { return }
                
                for i in 0..<input.count {
                    let novoNum = calcula(num: num, botao: input[i])
                    if vistos.insert(novoNum).inserted && novoNum < 10000 {
                        resp.append(novoNum)
                        apertaBotoesRec(num: novoNum)
                    }
                }
            }
            
            apertaBotoesRec(num: 0)
            
            let set = Set(resp)
            return set.reduce(0, +)
        }
        
        print(apertaBotoes2())
    }
}
