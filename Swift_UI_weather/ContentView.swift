import SwiftUI

struct ContentView: View {
    
    @State private var isNight = false
    
    
    
    var body: some View {
        ZStack {
            BackgroundView(
               isNight: $isNight
                
            )
            
            VStack{
                cityTextView(cityName: "Cupertino, CA")
                 
                VStack(spacing: 8){
                    Image(systemName: "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .frame(width: 165, height: 120)
                 
                       Text("76")
                        .font(.system(size: 70, weight: .medium))
                        .foregroundColor(.white)
                    
                }
                Spacer()
                HStack(spacing: 20){
                    WeatherDayView(
                        dayOfWeek: "TUE", imageName: "cloud.sun.fill", temprature: 48
                    )
                    WeatherDayView(
                        dayOfWeek: "WED", imageName: "sun.max.fill", temprature: 22
                    )
                    WeatherDayView(
                        dayOfWeek: "FRI", imageName: "sunset.fill", temprature: 52
                    )
                    WeatherDayView(
                        dayOfWeek: "SAT", imageName: "wind.snow", temprature: 18
                    )
                    WeatherDayView(
                        dayOfWeek: "SUN", imageName: "snow", temprature: -2
                    )
                }
                
                    Spacer()
                
                Button{
                    isNight.toggle();
                }label: {
                    WeatherButton(title:isNight ? "Day time" : "Change Day Time", textColor: .blue, backgroundColor: .white)
                }
                Spacer()
            }
            
        }
       
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

struct WeatherDayView: View {
    var dayOfWeek : String
    var imageName: String
    var temprature :Int
    var body: some View {
        VStack{
            Text(dayOfWeek)
                .font(.system(size: 16, weight: .medium, design: .default)).foregroundColor(.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 40, height: 40)
            
               Text("\(temprature)")
                .font(.system(size: 22,weight: .medium))
                .foregroundColor(.white)
        }
    }
}



struct BackgroundView: View {
  @Binding  var isNight : Bool
    var body: some View {
       
//        LinearGradient(gradient: Gradient(colors: [isNight ? .blue : .black,  .green]),
//                       startPoint: .topLeading, endPoint: .bottomTrailing)
//        .edgesIgnoringSafeArea(.all)
         ContainerRelativeShape()
            .fill(isNight ? Color.black.gradient :    Color.blue.gradient)
            .ignoresSafeArea()
    }
}

struct cityTextView: View {
    var cityName :String
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundColor(.white)
            .padding()
    }
}


struct MainWeatherStatusView: View {
    var imageName: String
    var body: some View {
        VStack(spacing:10){
            Image(systemName: imageName)
//                .symbolRenderingMode(.hierarchical )
                .resizable()
                .foregroundStyle(.mint)
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
        }
     
    }
}




