import Foundation

let calc = Calculator.shared
let calcSame = Calculator.shared
print("Singleton same instance: \(calc === calcSame)")

let a = Rational(numerator: 1, denominator: 2) // 1/2
let b = Rational(numerator: 1, denominator: 3) // 1/3
let c = Rational(numerator: 3, denominator: 4) // 3/4
let d = Rational(numerator: 1, denominator: 6) // 1/6

// Копіювання
let aCopy = a.copy() as! Rational
print("Original: \(a), Copy: \(aCopy), Equal: \(a == aCopy)")

// Операції
let sum = Calculator.add(a, b)          // 5/6
let diff = Calculator.subtract(c, a)    // 1/4
let prod = calc.multiply(a, c)          // 3/8
let quot = calc.divide(a, b)            // 3/2

print("Sum (1/2 + 1/3) = \(sum)")
print("Diff (3/4 - 1/2) = \(diff)")
print("Prod (1/2 * 3/4) = \(prod)")
print("Quot (1/2 / 1/3) = \(quot)")

// Порівняння
print("1/2 > 1/3: \(a > b)")
print("1/3 < 1/2: \(b < a)")
print("1/2 == copy: \(a == aCopy)")

// Пріоритет: 1/2 + 1/3 * 3/4 - 1/6 = 7/12
let exprResult = calc.evaluate(operands: [a, b, c, d], operators: ["+", "*", "-"])
print("Expression (1/2 + 1/3 * 3/4 - 1/6) = \(exprResult)")