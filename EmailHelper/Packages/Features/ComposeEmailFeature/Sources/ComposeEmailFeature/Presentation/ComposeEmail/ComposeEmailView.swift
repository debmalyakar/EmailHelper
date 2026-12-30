//
//  SwiftUIView.swift
//  ComposeEmailFeature
//
//  Created by debmalyakar on 27/12/26.
//

import SwiftUI
import DesignSystem
import AIKit

struct ComposeEmailView: View {
    @State var viewModel : ComposeEmailViewModel
    var body: some View {
        
        ZStack {
            Color(UIColor.systemGroupedBackground).ignoresSafeArea()
            VStack {
                ScrollView {
                    VStack(alignment: .leading) {
                                            
                        Button(action : {
                            viewModel.refreshAction()
                        } , label : {
                            Image(systemName: "clock.arrow.circlepath")
                                .resizable()
                                .frame(width: 25, height: 25)
                                .foregroundStyle(Color.accentColor)
                        })
                        .frame(width: 40, height: 40)
                        Text(viewModel.emailHelperText)
                            .bold()
                            .font(.system(size: 40))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.bottom, 20)
                        Text(viewModel.sayText)
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            
                        VStack {
                            TextField(viewModel.typeHereText, text: $viewModel.initialPrompt , axis : .vertical)
                                .lineLimit(5...8)
                                .font(.body)
                                .frame(height : 100)
                                .padding(10)
                                .limitTextField(text: $viewModel.initialPrompt, limit: viewModel.characterLimit)
                            
                            Text("\(viewModel.textCount)/\(viewModel.characterLimit)")
                                .font(.footnote)
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(10)
                        }
                        .background(content: {
                            Color.white
                        })
                        .cornerRadius(10)
                        
                        toneView
                        
                        helperView
                            .padding(.top)
                    }
                }
                .scrollDismissesKeyboard(.immediately)
                .background(            Color(UIColor.systemGroupedBackground).ignoresSafeArea())
                .padding(.horizontal)

                bottomEmailButton
                    .padding(.leading , 20)
                    .padding(.trailing , 20)
            }
        }
    }
    
    var bottomEmailButton : some View {
        Button(action : {} , label : {
            VStack(alignment: .center) {
                HStack (alignment: .center, content: {
                    Image(systemName: "sparkles")
                        .resizable()
                        .frame(width: 25, height: 25)
                        .foregroundStyle(.white)
                    Text(viewModel.writeEmailText)
                        .font(.headline)
                        .foregroundStyle(.white)
                })
                .padding(.top , 20)
                .padding(.bottom , 20)

            }
            .frame(maxWidth : .infinity)
            .background(Color.indigo)
            .cornerRadius(10)
           
            
        })
    }
    
    var toneView : some View {
        ToneView(
            headerText: viewModel.toneText,
            firstButtonText: viewModel.formalText,
            secondButtonText: viewModel.friendlyText,
            thirdButtonText: viewModel.shortText,
            firstButtonImage: Image(systemName: "briefcase"),
            secondButtonImage: Image(systemName: "face.smiling"),
            thirdButtonImage: Image(systemName: "bolt"),
            isFirstButtonSelected: viewModel.isFormalSelected,
            isSecondButtonSelected: viewModel.isFriendlySelected,
            isThirdButtonSelected: viewModel.isShortSelected,
            firstButtonCallback: {
                viewModel.formalTapped()
            },
            secondButtonCallback: {
                viewModel.friendlyTapped()
            },
            thirdButtonCallback: {
                viewModel.shortTapped()
            }
        )
            .frame(height: 55)
            .frame(maxWidth: .infinity, alignment: .center)
            .padding(EdgeInsets(top: 20, leading: 0, bottom: 8, trailing: 0))

    }
    
    var helperView : some View {
        VStack(alignment: .leading) {
            Text(viewModel.helperTeamText)
                .font(.headline)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)
                .padding(.top)

            Text(viewModel.agentsText)
                .font(.headline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading)
            
            HStack {
                HelperDisplayView(title: viewModel.understanderText, subTitle: viewModel.understanderModelText, imageName: "text.magnifyingglass", color: Color.blue)
                    .frame(maxWidth: .infinity)
                
                HelperDisplayView(title: viewModel.writerText, subTitle: viewModel.writerModelText, imageName: "pencil.line", color: Color.purple)
                    .frame(maxWidth: .infinity)

                HelperDisplayView(title: viewModel.checkerText, subTitle: viewModel.checkerModelText, imageName: "checkmark.seal", color: Color.green)
                    .frame(maxWidth: .infinity)
            }
            .padding(.top)
            .padding(.bottom)
        }
        .background(.white)
        .padding(.top , 8)
        .cornerRadius(10)
    }
}

#Preview {
    let onDeviceModelAvailability = OnDeviceAIModelAvailabilityImpl()
    let resolveModelUseCase = ResolveAgentModelsUseCase(availability: onDeviceModelAvailability)
    let vm = ComposeEmailViewModel(resolveAgentsModelUseCase: resolveModelUseCase)
    ComposeEmailView(viewModel: vm)
}
