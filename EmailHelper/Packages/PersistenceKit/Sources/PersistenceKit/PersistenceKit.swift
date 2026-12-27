// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
import SwiftData


// MARK: - Schema

enum EmailHelperScheme {
    static let all = Schema([
        
    ])
}
@MainActor
public final class SwiftDataManager {
    let modelContainer : ModelContainer
    let mainContext : ModelContext
    
    init(inMemory : Bool) {
        let configuration: ModelConfiguration
        if inMemory {
            configuration = ModelConfiguration(schema: EmailHelperScheme.all, isStoredInMemoryOnly: true)
        } else {
            let storeURL = URL.documentsDirectory.appendingPathComponent("AppDatabase.sqlite")
            configuration = ModelConfiguration(schema: EmailHelperScheme.all, url: storeURL)
        }
        
        do {
            modelContainer = try ModelContainer(for: EmailHelperScheme.all, configurations: [configuration])
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
        mainContext = modelContainer.mainContext
    }
    
    nonisolated static var isRunningTests: Bool {
        ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
    }
}
