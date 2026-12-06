import SwiftUI

struct ContentView: View{
var body: some View{
VStack(spacing:0){ 
  ForEach(1...8,id:\.self){row in
                           HStack(spacing:0){
                             ForEach(1...8,id:\.self){col in
                                                       Rectangle().fill((row+col)%2==0 ? .white : .green).aspectRatio(1,contentMode:.fit)}
                           }
                          }
}
}
}
