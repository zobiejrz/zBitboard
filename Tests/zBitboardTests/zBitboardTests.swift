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

@Test func testDirectionalFuncs() async throws {
    
    // all 9 directions
    let boardA = Bitboard.squareMask(Square.e4)
    
    #expect(Square(rawValue: boardA.neShift().popLSB()!.0) == Square.f5, "NE square is f5")
    #expect(Square(rawValue: boardA.nShift().popLSB()!.0) == Square.e5, "N square is e5",)
    #expect(Square(rawValue: boardA.nwShift().popLSB()!.0) == Square.d5, "NW square is d5",)
    #expect(Square(rawValue: boardA.eShift().popLSB()!.0) == Square.f4, "E square is f4",)
    #expect(Square(rawValue: boardA.wShift().popLSB()!.0) == Square.d4, "W square is d4",)
    #expect(Square(rawValue: boardA.seShift().popLSB()!.0) == Square.f3, "SE square is f3",)
    #expect(Square(rawValue: boardA.sShift().popLSB()!.0) == Square.e3, "S square is e3",)
    #expect(Square(rawValue: boardA.swShift().popLSB()!.0) == Square.d3, "SW square is d3",)
    
    // right 5 directions
    let boardB = Bitboard.squareMask(Square.a4)
    
    #expect(Square(rawValue: boardB.neShift().popLSB()!.0) == Square.b5, "NE square is b5")
    #expect(Square(rawValue: boardB.nShift().popLSB()!.0) == Square.a5, "N square is a5")
    #expect(Square(rawValue: boardB.eShift().popLSB()!.0) == Square.b4, "E square is b4")
    #expect(Square(rawValue: boardB.seShift().popLSB()!.0) == Square.b3, "SE square is b3")
    #expect(Square(rawValue: boardB.sShift().popLSB()!.0) == Square.a3, "S square is a3")
    #expect(boardB.swShift().popLSB() == nil, "SW square is nil")
    #expect(boardB.nwShift().popLSB() == nil, "NW square is nil")
    #expect(boardB.wShift().popLSB() == nil, "W square is nil")

    // left 5 directions
    let boardC = Bitboard.squareMask(Square.h4)
    
    #expect(Square(rawValue: boardC.nwShift().popLSB()!.0) == Square.g5, "NW square is g5")
    #expect(Square(rawValue: boardC.nShift().popLSB()!.0) == Square.h5, "N square is h5")
    #expect(Square(rawValue: boardC.wShift().popLSB()!.0) == Square.g4, "W square is g4")
    #expect(Square(rawValue: boardC.swShift().popLSB()!.0) == Square.g3, "SW square is g3")
    #expect(Square(rawValue: boardC.sShift().popLSB()!.0) == Square.h3, "S square is h3")
    #expect(boardC.neShift().popLSB() == nil, "NE square is nil")
    #expect(boardC.eShift().popLSB() == nil, "E square is nil")
    #expect(boardC.seShift().popLSB() == nil, "SE square is nil")
    
    // bottom 5 directions
    let boardD = Bitboard.squareMask(Square.e8)
    
    #expect(Square(rawValue: boardD.wShift().popLSB()!.0) == Square.d8, "W square is d8")
    #expect(Square(rawValue: boardD.swShift().popLSB()!.0) == Square.d7, "SW square is d7")
    #expect(Square(rawValue: boardD.sShift().popLSB()!.0) == Square.e7, "S square is e7")
    #expect(Square(rawValue: boardD.seShift().popLSB()!.0) == Square.f7, "SE square is f7")
    #expect(Square(rawValue: boardD.eShift().popLSB()!.0) == Square.f8, "E square is f8")
    #expect(boardD.nwShift().popLSB() == nil, "NW square is nil")
    #expect(boardD.neShift().popLSB() == nil, "NE square is nil")
    #expect(boardD.nShift().popLSB() == nil, "N square is nil")
    
    // top 5 directions
    let boardE = Bitboard.squareMask(Square.e1)
    
    #expect(Square(rawValue: boardE.wShift().popLSB()!.0) == Square.d1, "W square is d1")
    #expect(Square(rawValue: boardE.nwShift().popLSB()!.0) == Square.d2, "NW square is d2")
    #expect(Square(rawValue: boardE.nShift().popLSB()!.0) == Square.e2, "N square is e2")
    #expect(Square(rawValue: boardE.neShift().popLSB()!.0) == Square.f2, "NE square is f2")
    #expect(Square(rawValue: boardE.eShift().popLSB()!.0) == Square.f1, "E square is f1")
    #expect(boardE.seShift().popLSB() == nil, "SE square is nil")
    #expect(boardE.swShift().popLSB() == nil, "SW square is nil")
    #expect(boardE.sShift().popLSB() == nil, "S square is nil")
    
    // a8 corner
    let boardF = Bitboard.squareMask(Square.a8)
    
    #expect(Square(rawValue: boardF.sShift().popLSB()!.0) == Square.a7, "S square is a7")
    #expect(Square(rawValue: boardF.seShift().popLSB()!.0) == Square.b7, "SE square is b7")
    #expect(Square(rawValue: boardF.eShift().popLSB()!.0) == Square.b8, "E square is b8")
    #expect(boardF.nShift().popLSB() == nil, "N square is nil")
    #expect(boardF.wShift().popLSB() == nil, "W square is nil")
    #expect(boardF.swShift().popLSB() == nil, "SW square is nil")
    #expect(boardF.nwShift().popLSB() == nil, "NW square is nil")
    #expect(boardF.neShift().popLSB() == nil, "NE square is nil")
    
    // h8 corner
    let boardG = Bitboard.squareMask(Square.h8)
    
    #expect(Square(rawValue: boardG.sShift().popLSB()!.0) == Square.h7, "S square is h7")
    #expect(Square(rawValue: boardG.swShift().popLSB()!.0) == Square.g7, "SW square is g7")
    #expect(Square(rawValue: boardG.wShift().popLSB()!.0) == Square.g8, "W square is g8")
    #expect(boardG.nShift().popLSB() == nil, "N square is nil")
    #expect(boardG.eShift().popLSB() == nil, "E square is nil")
    #expect(boardG.seShift().popLSB() == nil, "SE square is nil")
    #expect(boardG.nwShift().popLSB() == nil, "NW square is nil")
    #expect(boardG.neShift().popLSB() == nil, "NE square is nil")
    
    // a1 corner
    let boardH = Bitboard.squareMask(Square.a1)
    
    #expect(Square(rawValue: boardH.nShift().popLSB()!.0) == Square.a2, "N square is a2")
    #expect(Square(rawValue: boardH.neShift().popLSB()!.0) == Square.b2, "NE square is b2")
    #expect(Square(rawValue: boardH.eShift().popLSB()!.0) == Square.b1, "E square is b1")
    #expect(boardH.sShift().popLSB() == nil, "S square is nil")
    #expect(boardH.wShift().popLSB() == nil, "W square is nil")
    #expect(boardH.swShift().popLSB() == nil, "SW square is nil")
    #expect(boardH.nwShift().popLSB() == nil, "NW square is nil")
    #expect(boardH.seShift().popLSB() == nil, "SE square is nil")
    
    // h1 corner
    let boardI = Bitboard.squareMask(Square.h1)
    
    #expect(Square(rawValue: boardI.nShift().popLSB()!.0) == Square.h2, "N square is h2")
    #expect(Square(rawValue: boardI.nwShift().popLSB()!.0) == Square.g2, "NW square is g2")
    #expect(Square(rawValue: boardI.wShift().popLSB()!.0) == Square.g1, "W square is g1")
    #expect(boardI.sShift().popLSB() == nil, "N square is nil")
    #expect(boardI.eShift().popLSB() == nil, "E square is nil")
    #expect(boardI.seShift().popLSB() == nil, "SE square is nil")
    #expect(boardI.swShift().popLSB() == nil, "NW square is nil")
    #expect(boardI.neShift().popLSB() == nil, "NE square is nil")
}

@Test func testStringToSquare() async throws {
    #expect(Square.stringToSquare("e4") == Square.e4, "These squares should match")
    #expect(Square.stringToSquare("a1") == Square.a1, "These squares should match")
    #expect(Square.stringToSquare("h8") == Square.h8, "These squares should match")
    #expect(Square.stringToSquare("d5") == Square.d5, "These squares should match")
}

@Test func testInvalidStringToSquare() async throws {
    #expect(Square.stringToSquare("123") == nil, "These squares should match")
    #expect(Square.stringToSquare("ab") == nil, "These squares should match")
    #expect(Square.stringToSquare("i3") == nil, "These squares should match")
    #expect(Square.stringToSquare("a0") == nil, "These squares should match")
}

@Test func testRankAndFile() async throws {
    #expect(Bitboard.rank(1) == Bitboard.rank1, "These should match")
    #expect(Bitboard.rank(2) == Bitboard.rank2, "These should match")
    #expect(Bitboard.rank(7) == Bitboard.rank7, "These should match")
    #expect(Bitboard.rank(8) == Bitboard.rank8, "These should match")
    
    #expect(Bitboard.file(1) == Bitboard.fileA, "These should match")
    #expect(Bitboard.file(8) == Bitboard.fileH, "These should match")
}

@Test func testInvalidRankAndFile() async throws {
    await #expect(processExitsWith: .failure) {
        let _ = Bitboard.file(0)
    }
    
    await #expect(processExitsWith: .failure) {
        let _ = Bitboard.file(9)
    }
    
    await #expect(processExitsWith: .failure) {
        let _ = Bitboard.rank(0)
    }
    
    await #expect(processExitsWith: .failure) {
        let _ = Bitboard.rank(9)
    }
}
