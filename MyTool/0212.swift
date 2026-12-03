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
                case .r: return 0
                case .o: return 1
                case .y: return 2
                case .g: return 3
                case .b: return 4
                case .v: return 5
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
    }
}
