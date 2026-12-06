import SwiftUI

struct ContentView: View{
var body: some View{
VStack(spacing:0){ 
  ForEach(1...8,id:\.self){row in
                           HStack(spacing:0){
                             ForEach(1...8,id:\.self){col in
                                                       Rectangle().fill((row+col)%2==0 ? Color(red: 238/255, green: 238/255, blue: 210/255). : Color(red: 118/255, green: 150/255, blue: 86/255)).aspectRatio(1,contentMode:.fit)}
                           }
                          }
}
}
}
