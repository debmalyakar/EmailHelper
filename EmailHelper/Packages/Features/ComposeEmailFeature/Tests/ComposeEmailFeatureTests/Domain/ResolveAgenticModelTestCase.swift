//
//  ResolveAgenticModelTestCase.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 30/12/26.
//

import XCTest
@testable import ComposeEmailFeature

final class ResolveAgenticModelTestCase: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
    }
    
    func test_Understander_OnDevice() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsAvailable())
        XCTAssertTrue(sut.understander == .onDevice, "On device model is not available")
    }
    
    func test_Understander_Cloud() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsNotAvailable())
        XCTAssertTrue(sut.understander == .cloud, "On device model is available")
    }
    
    func test_Writer_OnDevice_ButStill_Cloud() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsAvailable())
        XCTAssertTrue(sut.writer == .cloud, "Cloud model should be used for writer")
    }

    func test_Writer_Cloud() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsNotAvailable())
        XCTAssertTrue(sut.writer == .cloud, "Cloud model should be used for writer")
    }
    
    func test_Checker_OnDevice() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsAvailable())
        XCTAssertTrue(sut.checker == .onDevice, "On device model is not available")
    }
    
    func test_Checker_Cloud() throws {
        let sut = ResolveAgentModelsUseCase(availability: MockOnDeviceModelAvailability.getModelAsNotAvailable())
        XCTAssertTrue(sut.checker == .cloud, "On device model is not available")
    }
    
    
    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}

//struct ResolveAgentModelsUseCase {
//    let availability: OnDeviceAIModelAvailability
//
//    var understander: AiType { availability.isOnDeviceModelAvailable() ? .onDevice : .cloud }
//    var writer: AiType { .cloud }
//    var checker: AiType { availability.isOnDeviceModelAvailable() ? .onDevice : .cloud }
//    
//}

