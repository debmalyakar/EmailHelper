//
//  File.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 27/12/26.
//

import Foundation
import Observation
import Common

@Observable
final class ComposeEmailViewModel {
    let emailHelperText = "Email Helper"
    let sayText = "WHAT DO YOU WANT TO SAY"
    let typeHereText = "Type here"
    let writeEmailText = "Write my email"
    let toneText = "TONE"
    let formalText = "Formal"
    let friendlyText = "Friendly"
    let shortText = "Short"
    let helperTeamText = "Your helper team"
    let agentsText = "3 agents work one after other"
    let understanderText = "Understander"
    let writerText = "Writer"
    let checkerText = "Checker"
    let onDeviceText = "On Device"
    let cloudText = "Cloud"
    
    let characterLimit : Int = 500
    var initialPrompt : String = ""
    
    var textCount : Int {
        initialPrompt.count
    }
    
    func refreshAction() {
        initialPrompt = ""
    }
    
    var selectedTone: Tone = .formal
    
    func formalTapped() {
        selectedTone = .formal
    }
    
    func friendlyTapped() {
        selectedTone = .friendly
    }
    
    func shortTapped() {
        selectedTone = .short
    }
    
    var isFormalSelected: Bool {
        selectedTone == .formal
    }
    
    var isFriendlySelected: Bool {
        selectedTone == .friendly
    }
    
    var isShortSelected: Bool {
        selectedTone == .short
    }
}
