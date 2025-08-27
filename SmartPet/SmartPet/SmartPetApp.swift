import SwiftUI

@main
struct SmartPetApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject var modelData = ModelData()

    var body: some Scene {
        WindowGroup {
           RootView()
        }
    }
}

