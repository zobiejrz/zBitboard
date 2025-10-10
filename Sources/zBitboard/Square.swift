//
//  Square.swift
//  
//
//  Created by Ben Zobrist on 9/15/25.
//

public enum Square: Int, CaseIterable {
    case a1 = 0, b1, c1, d1, e1, f1, g1, h1,
         a2, b2, c2, d2, e2, f2, g2, h2,
         a3, b3, c3, d3, e3, f3, g3, h3,
         a4, b4, c4, d4, e4, f4, g4, h4,
         a5, b5, c5, d5, e5, f5, g5, h5,
         a6, b6, c6, d6, e6, f6, g6, h6,
         a7, b7, c7, d7, e7, f7, g7, h7,
         a8, b8, c8, d8, e8, f8, g8, h8
    
    public static func stringToSquare(_ square: String) -> Square? {
        guard square.count == 2,
              let fileChar = square.first,
              let rankChar = square.last,
              let file = "abcdefgh".firstIndex(of: fileChar),
              let rank = Int(String(rankChar))
        else {
            return nil
        }
        
        let fileIndex = "abcdefgh".distance(from: "abcdefgh".startIndex, to: file)
        let rankIndex = rank - 1
        
        let value = rankIndex * 8 + fileIndex
        
        if value >= 0 && value < 64 {
            return Square(rawValue: value)!
        } else {
            return nil
        }
    }
}

public enum Rank: Int, CaseIterable {
    case a=0, b, c, d, e, f, g, h
}

public enum File: Int, CaseIterable {
    case one=0, two, three, four, five, six, seven, eight
}
