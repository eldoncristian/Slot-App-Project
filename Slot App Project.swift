import SwiftUI

struct ContentView: View {
	
	@State private var symbols =  [ "apple", "star", "cherry"]
	@State private var numbers =[1, 2, 0]
	@State private var backgrounds = [Color.white, Color.white, Color.white]
	@State private var credits = 1000
	private var betAmount = 5
	
	var body: some View{
	
	ZStack {
		
		Rectangle()
		.foregroundColor(Color(red: 200/255,
		green: 143/255, blue: 32/255))
		.edgesIgnoringSafeArea(.all)
		
		Rectangle()
		   .foregroundColor(Color(red: 200/255,
		   green: 195/255, blue: 76/255))
		   .rotationEffect(Angle(degrees: 45))
		   .edgesIgnoringSafeArea(.all)
		
		VStack {
			HStack {
				Image(systemName: ¨star.fill¨)
				     .foregroundColor(.yellow)
				
			     Text(¨SwiftUI Slots¨)
			         .bold()
				     .foregroundColor(.white)
				 
			     Image(systemName: ¨star.fill¨)
				     .foregroundColor(.yellow)
			}.scaleEffect(2)
			
			Text(¨Credits: ¨ + String(credits))
			         .foregroundColor(.black)
				     .padding(.all, 10)
				     .background(Color.white.opacity(0.5))
				     .cornerRadius(20)}
		//cards		 
			HStack{
				spacer()

				CardView(Symbol: $symbols[numbers[0]],
						background: $backgrounds[0])

                CardView(Symbol: $symbols[numbers[1]],
						background: $backgrounds[1])
				
                CardView(Symbol: $symbols[numbers[2]],
						background: $backgrounds[2])
				
				spacer()
					 
				Button(action: {
					
					self.numbers[0] = Int.random(in:
					     0...self.symbols.count - 1)
						 
					self.numbers[1] = Int.random(in:
					     0...self.symbols.count - 1)
						 
					self.numbers[2] = Int.random(in:
					     0...self.symbols.count - 1)
						 
					if self.numbers[0] == self.numbers[1] &&
					     self.numbers[1] == self.numbers[2] {
							 
						 self.credits += self.betAmount * 10
						 }
						 else{
							 self.credits -= self.betAmount
						 }
					
				}){
					Text(¨Spin¨)
					.bold()
					     .foregroundColor(.white)
						 .padding(.all, 10)
						 .padding( [ .leading, .trailing], 30)
						 .background(Color.pink)
					.cornerRadius(20)
				}
				
				spacer()
						 
	}
	}
}

struct ContentView_Previews: PreviewProvider
{
	static var previews: some View{
		ContentView()
	}

}
