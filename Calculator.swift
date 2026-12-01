import Foundation

final class Calculator {
    static let shared = Calculator()

    var operands: [Rational] = []
    var operators: [String] = []

    private init() {}

    // Методи класу для '+' та '-'
    static func add(_ first: Rational, _ second: Rational) -> Rational {
        let a = first.copy() as! Rational
        let b = second.copy() as! Rational
        return a.adding(b)
    }

    static func subtract(_ first: Rational, _ second: Rational) -> Rational {
        let a = first.copy() as! Rational
        let b = second.copy() as! Rational
        return a.subtracting(b)
    }

    // Методи екземпляра для '*' та '/'
    func multiply(_ first: Rational, _ second: Rational) -> Rational {
        let a = first.copy() as! Rational
        let b = second.copy() as! Rational
        return a.multiplying(by: b)
    }

    func divide(_ first: Rational, _ second: Rational) -> Rational {
        let a = first.copy() as! Rational
        let b = second.copy() as! Rational
        return a.dividing(by: b)
    }

    // Обчислення з пріоритетом (*, / перед +, -) без дужок
    func evaluate(operands: [Rational], operators: [String]) -> Rational {
        precondition(!operands.isEmpty, "Operands array cannot be empty")
        precondition(operands.count == operators.count + 1, "Invalid operands/operators count")

        self.operands = operands
        self.operators = operators

        var highPriorityValues: [Rational] = [operands[0].copy() as! Rational]
        var lowPriorityOps: [String] = []

        // Крок 1: '*' та '/'
        for i in 0..<operators.count {
            let op = operators[i]
            let nextVal = operands[i + 1].copy() as! Rational

            if op == "*" {
                let prevVal = highPriorityValues.removeLast()
                highPriorityValues.append(multiply(prevVal, nextVal))
            } else if op == "/" {
                let prevVal = highPriorityValues.removeLast()
                highPriorityValues.append(divide(prevVal, nextVal))
            } else {
                lowPriorityOps.append(op)
                highPriorityValues.append(nextVal)
            }
        }

        // Крок 2: '+' та '-' зліва направо
        var result = highPriorityValues[0].copy() as! Rational
        for i in 0..<lowPriorityOps.count {
            let op = lowPriorityOps[i]
            let rhs = highPriorityValues[i + 1]

            if op == "+" {
                result = Calculator.add(result, rhs)
            } else if op == "-" {
                result = Calculator.subtract(result, rhs)
            } else {
                fatalError("Unsupported operator: \(op)")
            }
        }

        return result
    }
}