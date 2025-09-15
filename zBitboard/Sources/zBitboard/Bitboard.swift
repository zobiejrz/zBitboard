//
//  Bitboard.swift
//  
//
//  Created by Ben Zobrist on 9/15/25.
//

import Foundation

public typealias Bitboard = UInt64

public extension Bitboard {
    // MARK: - Utility masks
    public static let full: Bitboard  = 0xFFFFFFFFFFFFFFFF
    public static let empty: Bitboard = 0x0
    
    public static let fileA: Bitboard = 0x0101010101010101
    public static let fileH: Bitboard = 0x8080808080808080
    public static let rank2: Bitboard = 0x000000000000FF00
    public static let rank7: Bitboard = 0x00FF000000000000
    public static let rank8: Bitboard = 0xFF00000000000000
    public static let rank1: Bitboard = 0x00000000000000FF
    
    public static let dark: Bitboard  = 0xAA55AA55AA55AA55
    public static let light: Bitboard = ~dark
    
    // MARK: - Helper functions
    
    public func popLSB() -> (index: Int, newBitboard: Bitboard)? {
        guard self != 0 else { return nil }
        let lsb = self & (~self + 1)
        let index = self.trailingZeroBitCount
        let newBoard = self ^ lsb
        return (index, newBoard)
    }
    
    public static func squareMask(_ square: Square) -> Bitboard {
        return 1 << square.rawValue
    }
    
    public func hasPiece(on square: Square) -> Bool {
        return (self & Bitboard.squareMask(square)) != 0
    }
    
    // MARK: - Print function
    
    public func boardString(borders: Bool = true) -> String {
        
        // 8 . . . . . . . .
        // 7 . . . . . . . .
        // 6 . . . . . . . .
        // 5 . . . . . . . .
        // 4 . . . . . . . .
        // 3 . . . . . . . .
        // 2 . . . . . . . .
        // 1 . . . . . . . .
        //   a b c d e f g h
        
        var output: [String] = []
        
        if borders {
            output.append("  a b c d e f g h")
        }
        
        for r in Rank.allCases {
            var row: String = borders ? "\(r.rawValue + 1)" : ""
            for f in File.allCases {
                let tmp = Square(rawValue: (r.rawValue * 8) + f.rawValue)!
                if self.hasPiece(on: tmp) {
                    row.append(" x")
                } else {
                    row.append(" .")
                }
            }
            row.append("\n")
            output.append(row)
        }
        
        return output.reversed().joined(separator:"")
    }
}
