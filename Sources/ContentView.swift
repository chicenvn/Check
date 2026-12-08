import SwiftUI

struct ContentView: View{
    @State private var board: [[String]] = 
    [["♜", "♞", "♝", "♛", "♚", "♝", "♞", "♜"],
     Array(repeating: "♟", count: 8),
     Array(repeating: "", count: 8),
     Array(repeating: "", count: 8),
     Array(repeating: "", count: 8),
     Array(repeating: "", count: 8),
     Array(repeating: "♙", count: 8),
     ["♖", "♘", "♗", "♕", "♔", "♗", "♘", "♖"]]
    @State private var selected: (row: Int, col: Int)? = nil
    @State private var isWhiteTurn = true
    let lightSquare = Color(red: 238/255, green: 238/255, blue: 210/255)
    let darkSquare = Color(red: 118/255, green: 150/255, blue: 86/255)
    let whitePieces = "♙♖♘♗♕♔"
    let blackPieces = "♟♜♞♝♛♚"
    var body: some View{
        VStack(spacing:0){ 
            ForEach(0..<8,id:\.self){row in
                HStack(spacing:0){
                    ForEach(0..<8,id:\.self){col in
                        ZStack{
                            Rectangle()
                                .fill((row+col)%2==0 ? lightSquare : darkSquare)
                                .aspectRatio(1,contentMode:.fit)
                            if let sel = selected, sel.row == row && sel.col == col {
                                Rectangle().fill(.yellow.opacity(0.45))
                                Text(board[row][col])
                                    .font(.system(size:86))
                                    .foregroundColor(.black)
                            }
                        }
                        .onTapGesture{
                             handleTap(row,col)
                    }
                    }
                }
            }
        }  
    }
        func isWhite(_ piece: String) -> Bool {
            whitePieces.contains(piece) && !piece.isEmpty
        }
        func isBlack(_ piece: String) -> Bool {
            blackPieces.contains(piece) && !piece.isEmpty
        }
        func handleTap(_ row: Int,_ col: Int) {
            let tappedPiece = board[row][col]
            let isMyPiece = isWhiteTurn ? isWhite(tappedPiece) : isBlack(tappedPiece)
            if let from = selected {
                if from.row == row && from.col == col {
                    selected = nil
                } else if isMyPiece {
                    selected = (row,col)
                } else {
                    board[row][col] = board[from.row][from.col]
                    board[from.row][from.col] = ""
                    selected = nil
                    isWhiteTurn.toggle()
                }
            } else if isMyPiece {
                selected = (row,col)
            }
        }
    }
