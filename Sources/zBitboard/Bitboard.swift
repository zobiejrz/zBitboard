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
    static let full: Bitboard  = 0xFFFFFFFFFFFFFFFF
    static let empty: Bitboard = 0x0
    
    static let fileA: Bitboard = 0x0101010101010101
    static let fileH: Bitboard = 0x8080808080808080
    static let rank2: Bitboard = 0x000000000000FF00
    static let rank7: Bitboard = 0x00FF000000000000
    static let rank8: Bitboard = 0xFF00000000000000
    static let rank1: Bitboard = 0x00000000000000FF
    
    static let dark: Bitboard  = 0xAA55AA55AA55AA55
    static let light: Bitboard = ~dark
    
    static func rank(_ rank: Int) -> Bitboard? {
        precondition((1...8).contains(rank), "Rank must be between 1 and 8")
        let mask: Bitboard = 0xFF
        return mask << ((rank - 1) * 8)
    }
    
    static func file(_ file: Int) -> Bitboard? {
        precondition((1...8).contains(file), "Rank must be between 1 and 8")
        let mask: Bitboard = 0x0101010101010101
        return mask << (file - 1)
    }
    
    // MARK: - Helper functions
    
    func popLSB() -> (index: Int, newBitboard: Bitboard)? {
        guard self != 0 else { return nil }
        let lsb = self & (~self + 1)
        let index = self.trailingZeroBitCount
        let newBoard = self ^ lsb
        return (index, newBoard)
    }
    
    static func squareMask(_ square: Square) -> Bitboard {
        return 1 << square.rawValue
    }
    
    func hasPiece(on square: Square) -> Bool {
        return (self & Bitboard.squareMask(square)) != 0
    }
    
    // MARK: - Directional shifts
    
    func nShift() -> Bitboard {
        return (self & ~Bitboard.rank8) << 8
    }
    
    func nwShift() -> Bitboard {
        return (self & ~Bitboard.rank8 & ~Bitboard.fileA) << 7
    }
    
    func neShift() -> Bitboard {
        return (self & ~Bitboard.rank8 & ~Bitboard.fileH) << 9
    }
    
    func eShift() -> Bitboard {
        return (self & ~Bitboard.fileH) << 1
    }
    
    func wShift() -> Bitboard {
        return (self & ~Bitboard.fileA) >> 1
    }
    
    func sShift() -> Bitboard {
        return (self & ~Bitboard.rank1) >> 8
    }
    
    func swShift() -> Bitboard {
        return (self & ~Bitboard.rank1 & ~Bitboard.fileA) >> 9
    }
    
    func seShift() -> Bitboard {
        return (self & ~Bitboard.rank1 & ~Bitboard.fileH) >> 7
    }
    
    // MARK: - Print function
    
    func boardString(borders: Bool = true) -> String {
        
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
