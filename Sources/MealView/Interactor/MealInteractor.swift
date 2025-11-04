//
//  MealPresenter.swift
//  MealView
//
//  Created by Nunu Nugraha on 22/10/25.
//

import Core
import Combine

public protocol MealInteractorProtocol {
    func getMeal(meal: MealDomainModel) -> AnyPublisher<MealDomainModel, Error>
    func meal() -> MealDomainModel
    func updateFavoriteMeal(id: String) -> AnyPublisher<MealDomainModel, Error>
}

public struct MealInteractor: MealInteractorProtocol {
  
    private let mealModel: MealDomainModel
    private let mealUseCase: any GetMealByIdUseCase
    private let updateFavoriteUseCase: any UpdateFavoriteMealUseCase
  
    public init(
        mealModel: MealDomainModel,
        mealUseCase: any GetMealByIdUseCase,
        updateFavoriteUseCase: any UpdateFavoriteMealUseCase
    ) {
        self.mealModel = mealModel
        self.mealUseCase = mealUseCase
        self.updateFavoriteUseCase = updateFavoriteUseCase
    }
    
    public func getMeal(meal: MealDomainModel) -> AnyPublisher<MealDomainModel, any Error> {
        self.mealUseCase.execute(request: meal.id)
    }
    
    public func meal() -> MealDomainModel {
        return self.mealModel
    }

    public func updateFavoriteMeal(id: String) -> AnyPublisher<MealDomainModel, any Error> {
        return self.updateFavoriteUseCase.execute(request: id)
    }
}
