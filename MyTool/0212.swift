//
//  0212.swift
//  MyTool
//
//  Created by Isabela Hissa Pinto on 02/12/26.
//

import Foundation

enum Dia02 {
    static func run() {
        let input = Array( "ryvgrvvyoovvoyygyrvogorovroogoyoryyyrgvovrvoyovgovovorygvggooogrryvygrvggrgroyvvgvoyororooyroorroygvvrrryyyvgvvooyvvyvgrgogoorrvvgvyvooyvgrvovoygrryroovoogvrgyyogrryyyoovvoyyyyyvyovvooyvvoyggyoooryyryoyoyryygrovoovrooyrgogorovvrovgrvyoorvoyyovyoyroorrrvgvogyyoovoovgryrgoogovrgvoyvvoorvoovvrgyroogrovoyooyvrvgryorgyoogyvgrryggrggrvovovvroygovgyvororvgrgyroorvgvyrgvoorryroyoygovovygoorryyoooggoooyoygvgvrgooovoyovoryvrorrorgygyrgogyrgggyyooovvygoyogvvoogrgoorrovvovovggvroyrvgvvvooyvovrooyroorvyyyyoygoyooogyogvvoygyrvrrroyrvoooooryovvyryovoyvgvrroooyvvvgyrgoooyooogrrorvroyyvroyvogvyvyorovooyroyrogoooryryyrrogogrgorrgrovyoyovvvvygovovovvrogggvvovrogoyvvorooyyryvoyvvrgooyvvvygrvrggvrorogvvovoorvyyvoogrgoroorvoorgvyryorvgggvyyogogyooovgrvvoovyyrrryryyroovyryvryovrgrorvrvvogoovoryoyoyrvvoorgyogvvvgogyrrvgrrvoogyrgggorvoorovrvyovyroroyoygyoyroyovyyvogoyygryvorgroyyygryvryrgrygvggvggryyyoovvyovyyygyorvvyyyorvgrrvrvyrvooooryooooogogvyrgvvggyrogovorryvvoyoorrvryyyrooroooogrogryvvvgggr")
        
//        let loop = Array("roygbv")
        
        enum paths: Character {
            case r = "r"
            case o = "o"
            case y = "y"
            case g = "g"
            case b = "b"
            case v = "v"
            
            var index: Int {
                switch self {
                case .r: return 6 // r -> y: 6 - 6 + 2 = 2 | r -> g: 6 - 6 + 3 = 3
                case .o: return 1
                case .y: return 2
                case .g: return 3
                case .b: return 4 // b -> o: 6 - 4 + 1 = 3 | b -> g: 6 - 4 + 3 = 5
                case .v: return 5 //v -> b: 6 - 5 + 4 = 5 | v -> g: 6 - 5 + 3 = 4
                }
            }
            
        }
        
        // Somatório de pulos
        var jumpCounts = 6 //Começa no r
        
        for (i, ch) in input.enumerated() {
            guard i < input.count - 1 else { break }
            
            let l = paths(rawValue: ch)?.index ?? 0
            let r = paths(rawValue: input[i+1])?.index ?? 0
            
            let add = r == l ? 6 : (r - l + 6) % 6 //aritmética modular -> relógio
            jumpCounts += add
        }
        
        print("A quantidade de pulos total foi \(jumpCounts).")
        
        
        //MARK: -  Parte 2
        
        var qtdDict: [Character:Int] = [:]
        for ch in input {
            qtdDict[ch, default: 0] += 1
        }
        
        let bestOrder = Array("rvbgyo")
        var rearrangedJumpCounts = 0
        var previousChar: Character = "r"
        
        for i in 0..<6 {
            if qtdDict.keys.contains(bestOrder[i]) {
                let ch = bestOrder[i]
                let indexActualChar = paths(rawValue: ch)?.index ?? 0
                
                if ch == "r" { rearrangedJumpCounts += indexActualChar * qtdDict[ch, default: 0] }
                else {
                    let indexPreviousChar = paths(rawValue: previousChar)?.index ?? 0
                    let firstDistance = 6 - indexPreviousChar + indexActualChar
                    
                    rearrangedJumpCounts += firstDistance + (qtdDict[ch, default: 0] - 1) * 6
                    previousChar = ch
                }
            }
        }
        
        print("A quantidade de pulos com o input reorganizado foi \(rearrangedJumpCounts).")
    }
}
