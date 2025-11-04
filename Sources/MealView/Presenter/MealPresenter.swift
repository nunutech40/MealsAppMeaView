//
//  MealPresenter.swift
//  MealView
//
//  Created by Nunu Nugraha on 22/10/25.
//

import Foundation
import Combine
import Core
import SwiftUI

public class MealPresenter: ObservableObject {
    
    private let interactor: MealInteractorProtocol
    private var cancellables = Set<AnyCancellable>()
    
    // variable error for general
    @Published public var errorMessage: String = ""

    // variable published for meal
    @Published public var mealLoadingState: Bool = false
    @Published public var isError: Bool = false
    @Published public var meal: MealDomainModel
    
    public init(interactor: MealInteractorProtocol) {
        self.interactor = interactor
        self.meal = interactor.meal()
    }
    
    public func getMeal() {
        
        guard !mealLoadingState else { return }
        
        mealLoadingState = true
        errorMessage = ""
        
        interactor.getMeal(meal: self.meal)
            .receive(on: RunLoop.main)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.isError = false
                case .finished:
                    self.mealLoadingState = false
                }
            }, receiveValue: { [weak self] mealResult in
                self?.meal = mealResult
            })
            .store(in: &cancellables)
    }
    
    public func updateFavoriteMeal() {
        
        mealLoadingState = true
        errorMessage = ""
        
        interactor.updateFavoriteMeal(id: meal.id)
            .receive(on: RunLoop.main)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.isError = false
                case .finished:
                    self.mealLoadingState = false
                }
            }, receiveValue: { [weak self] mealResult in
                self?.meal = mealResult
            })
            .store(in: &cancellables)
        
    }
}
