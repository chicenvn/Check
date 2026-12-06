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
  let lightSquare = Color(red: 238/255, green: 238/255, blue: 210/255)
  let darkSquare = Color(red: 118/255, green: 150/255, blue: 86/255)
  var body: some View{
  VStack(spacing:0){ 
    ForEach(0..<8,id:\.self){row in
       HStack(spacing:0){
         ForEach(0..<8,id:\.self){col in
            ZStack{
              Rectangle()
                 .fill((row+col)%2==0 ? lightSquare : darkSquare)
                 .aspectRatio(1,contentMode:.fit)
                 Text(board[row][col])
                 .font(.system(size:36))
                 .foregroundColor(.black)
               }
             }
           }
         }
       }
    }  
  }
