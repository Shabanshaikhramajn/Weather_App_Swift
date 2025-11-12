//
//  WeatherButton.swift
//  Swift_UI_weather
//
//  Created by shaban shaikh on 08/08/25.
//

import SwiftUI



struct WeatherButton: View {
    var title: String
    var textColor: Color
    var backgroundColor: Color
    
    
    var body : some View {
        VStack{
            
            Text(title)
                .frame(width: 280, height: 50)
                .bold()
                .background(backgroundColor)
               
                .font(.system(size: 20,weight: .bold, design: .default))
                .cornerRadius(10)
            
            Text(title)
                .frame(width: 280, height: 50)
                .background(backgroundColor)
               
                .font(.system(size: 20,weight: .bold, design: .default))
                .cornerRadius(10)
        }
        .foregroundColor(textColor)
    }
}

