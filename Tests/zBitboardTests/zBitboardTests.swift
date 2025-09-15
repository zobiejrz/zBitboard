import Testing
@testable import zBitboard

@Test func testMasks() async throws {
    // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    
    #expect(Bitboard.dark.hasPiece(on: Square.a1), "a1 is a dark square")
    #expect(Bitboard.dark.nonzeroBitCount == 32, "There are 32 dark squares")

    
    #expect(Bitboard.light.hasPiece(on: Square.a8), "a8 is a light square")
    #expect(Bitboard.light.nonzeroBitCount == 32, "There are 32 light squares")
    
    
    #expect(Bitboard.light | Bitboard.dark == Bitboard.full, "light | dark squares = full board smh")
    #expect(Bitboard.light & Bitboard.dark == Bitboard.empty, "light & dark squares = empty board smh")
    
    #expect(Bitboard.fileA.hasPiece(on: Square.a1), "a1 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a2), "a2 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a3), "a3 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a4), "a4 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a5), "a5 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a6), "a6 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a7), "a7 is on the a file")
    #expect(Bitboard.fileA.hasPiece(on: Square.a8), "a8 is on the a file")
    #expect(Bitboard.fileA.nonzeroBitCount == 8, "There are 8 squares on the A file")
    
    
    #expect(Bitboard.fileH.hasPiece(on: Square.h1), "h1 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h2), "h2 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h3), "h3 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h4), "h4 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h5), "h5 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h6), "h6 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h7), "h7 is on the h file")
    #expect(Bitboard.fileH.hasPiece(on: Square.h8), "h8 is on the h file")
    #expect(Bitboard.fileH.nonzeroBitCount == 8, "There are 8 squares on the h file")
    
    
    #expect(Bitboard.rank1.hasPiece(on: Square.a1), "a2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.b1), "b2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.c1), "c2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.d1), "d2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.e1), "e2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.f1), "f2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.g1), "g2 is on rank 1")
    #expect(Bitboard.rank1.hasPiece(on: Square.h1), "h2 is on rank 1")
    #expect(Bitboard.rank1.nonzeroBitCount == 8, "There are 8 squares on rank 1")
    
    
    #expect(Bitboard.rank2.hasPiece(on: Square.a2), "a2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.b2), "b2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.c2), "c2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.d2), "d2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.e2), "e2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.f2), "f2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.g2), "g2 is on rank 2")
    #expect(Bitboard.rank2.hasPiece(on: Square.h2), "h2 is on rank 2")
    #expect(Bitboard.rank2.nonzeroBitCount == 8, "There are 8 squares on rank 2")
    
    
    #expect(Bitboard.rank7.hasPiece(on: Square.a7), "a7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.b7), "b7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.c7), "c7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.d7), "d7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.e7), "e7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.f7), "f7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.g7), "g7 is on rank 7")
    #expect(Bitboard.rank7.hasPiece(on: Square.h7), "h7 is on rank 7")
    #expect(Bitboard.rank7.nonzeroBitCount == 8, "There are 8 squares on rank 7")
    
    
    #expect(Bitboard.rank8.hasPiece(on: Square.a8), "a8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.b8), "b8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.c8), "c8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.d8), "d8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.e8), "e8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.f8), "f8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.g8), "g8 is on rank 8")
    #expect(Bitboard.rank8.hasPiece(on: Square.h8), "h8 is on rank 8")
    #expect(Bitboard.rank8.nonzeroBitCount == 8, "There are 8 squares on rank 2")
}

@Test func testSquareMask() async throws {
    // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    
    let e4Board = Bitboard.squareMask(Square.e4)
    print(e4Board.boardString())
    #expect(e4Board.hasPiece(on: Square.e4), "e4 is masked")
    #expect((e4Board & Bitboard.light).hasPiece(on: Square.e4), "e4 is a light square")
    #expect(!(e4Board & Bitboard.dark).hasPiece(on: Square.e4), "e4 is not a dark square")
    
    
    let e5Board = Bitboard.squareMask(Square.e5)
    print(e5Board.boardString())
    #expect(e5Board.hasPiece(on: Square.e5), "e5 is masked")
    #expect(!(e5Board & Bitboard.light).hasPiece(on: Square.e5), "e5 is not a light square")
    #expect((e5Board & Bitboard.dark).hasPiece(on: Square.e5), "e5 is a dark square")
}

@Test func testPopLSB() async throws {
    
    var board = Bitboard.full
    for s in Square.allCases {
        let tmp = board.popLSB()!
        let square = Square(rawValue: tmp.0)!
        let resultBoard = tmp.1
        
        
        #expect(board.nonzeroBitCount > resultBoard.nonzeroBitCount, "The number of bits should be strictly less")
        #expect(resultBoard | Bitboard.squareMask(square) == board, "Adding the square back gets the original board")
        #expect(resultBoard & Bitboard.squareMask(square) == Bitboard.empty, "The LSB was removed")
        #expect(s == square, "a1 -> h8 LSB -> MSB")

        board = resultBoard
    }
}

@Test func testBoardStrings() async throws {
    
    
    #expect((Bitboard.dark | Bitboard.light).boardString() == Bitboard.full.boardString(), "Board strings should match")
    #expect((Bitboard.dark & Bitboard.light).boardString() == Bitboard.empty.boardString(), "Board strings should match")
    
}

