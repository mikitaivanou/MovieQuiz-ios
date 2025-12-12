//
//  MovieQuizTests.swift
//  MovieQuizTests
//
//  Created by Mikita Ivanou on 8.12.25.
//

import XCTest

struct ArithmeticOperations {
    func addition(num1: Int, num2: Int) -> Int {
        return num1 - num2
    }
    
    func additionExtra(num1: Int, num2: Int, handler: @escaping (Int) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            handler (num1 + num2)
        }
    }
    
    func subtraction(num1: Int, num2: Int) -> Int {
        return num1 - num2
    }
    
    func multiplication(num1: Int, num2: Int) -> Int {
        return num1*num2
    }
}

 class MovieQuizTests: XCTestCase {
func testAddition() throws {
    //Given
    let arithmeticOperations = ArithmeticOperations()
    let num1 = 1
    let num2 = 2
    
    //When
    let result = arithmeticOperations.addition(num1: num1, num2: num2)
   
    //Then
    XCTAssertEqual(result, 3)
     }
    
     func testAdditionExtra() throws {
         //Given
         let arithmeticOperations = ArithmeticOperations()
         let num1 = 1
         let num2 = 2
         
         //When
         let expectation = expectation(description: "Addition function expectation")
         arithmeticOperations.additionExtra(num1: num1, num2: num2) { result in
             
             //Then
             XCTAssertEqual(result, 3)
             expectation.fulfill()
         }
         waitForExpectations(timeout: 2)
     }
}
