//
//  ContentView.swift
//  MapKitDemo
//
//  Created by Hugo Infante on 11/12/25.
//

import SwiftUI
import MapKit

struct ContentView: View {
    
    let campus = CLLocationCoordinate2D(
        latitude: 25.9021,
        longitude: -97.5104)
    
    let TSC = CLLocationCoordinate2D(
        latitude: 25.898495,
        longitude: -97.492075)
    
    let Lighthouse = CLLocationCoordinate2D(
        latitude: 26.07795,
        longitude: -97.20739)
    
    let SpaceX = CLLocationCoordinate2D(
        latitude: 25.98667,
        longitude: -97.18521)
    
    let Shibuya = CLLocationCoordinate2D(
        latitude: 35.658450,
        longitude: 139.700060)
    
    let Whataburger = CLLocationCoordinate2D(
        latitude: 27.72760,
        longitude: -97.37945)
    
    let Eye = CLLocationCoordinate2D(
        latitude: 32.78119,
        longitude: -96.79842)
    
    @State var camera: MapCameraPosition = .automatic
    
    var body: some View {
        Map(position: $camera) {
            
            Marker("ITEC CAMPUS", systemImage: "building", coordinate: campus).tint(.blue)
            
            Marker("Main CAMPUS", systemImage: "building.columns", coordinate: TSC).tint(.orange)
            
            Marker("Port Isabel Lighthouse", systemImage: "building", coordinate: Lighthouse).tint(.yellow)
            
            Marker("Elon Musk's Clubhouse", systemImage: "building", coordinate: SpaceX)
            
            Annotation("Shibuya Crossing", coordinate: Shibuya) {
                Image(systemName: "building")
                    .foregroundStyle(.white)
                    .padding()
                    .background(.red)
            }
            
            Marker("First Whataburger", systemImage: "building", coordinate: Whataburger).tint(.orange)
            
            Marker("Giant Eyeball", systemImage: "eye", coordinate: Eye).tint(.black)
        }
        .safeAreaInset(edge: .bottom) {
            HStack {
                Spacer()
                Button {
                    camera = .region(MKCoordinateRegion(center: campus, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("ITEC CAMPUS")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: TSC, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("MAIN CAMPUS")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: Lighthouse, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("PIL")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: SpaceX, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("Elon")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: Shibuya, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("Shibuya Crossing")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: Whataburger, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("First Whataburger")
                }
                Button {
                    camera = .region(MKCoordinateRegion(center: Eye, latitudinalMeters: 200, longitudinalMeters: 200))
                } label: {
                    Text("Giant Eyeball")
                }
                Spacer()
            }
            .padding(.top)
            .background(.thinMaterial)
        }
        .mapStyle(.imagery)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
