import Foundation

final class Rational: NSObject, NSCopying, Comparable {
    var numerator: Int
    var denominator: Int

    init(numerator: Int, denominator: Int) {
        precondition(denominator != 0, "Denominator cannot be zero")
        self.numerator = numerator
        self.denominator = denominator
        super.init()
        normalize()
    }

    private func gcd(_ a: Int, _ b: Int) -> Int {
        var x = abs(a)
        var y = abs(b)
        while y != 0 {
            let temp = x % y
            x = y
            y = temp
        }
        return x == 0 ? 1 : x
    }

    private func normalize() {
        if denominator < 0 {
            numerator = -numerator
            denominator = -denominator
        }
        if numerator == 0 {
            denominator = 1
            return
        }
        let divisor = gcd(numerator, denominator)
        numerator /= divisor
        denominator /= divisor
    }

    // Безпосереднє виконання операцій класом Rational
    func adding(_ other: Rational) -> Rational {
        let num = numerator * other.denominator + other.numerator * denominator
        let den = denominator * other.denominator
        return Rational(numerator: num, denominator: den)
    }

    func subtracting(_ other: Rational) -> Rational {
        let num = numerator * other.denominator - other.numerator * denominator
        let den = denominator * other.denominator
        return Rational(numerator: num, denominator: den)
    }

    func multiplying(by other: Rational) -> Rational {
        let num = numerator * other.numerator
        let den = denominator * other.denominator
        return Rational(numerator: num, denominator: den)
    }

    func dividing(by other: Rational) -> Rational {
        precondition(other.numerator != 0, "Division by zero rational number")
        let num = numerator * other.denominator
        let den = denominator * other.numerator
        return Rational(numerator: num, denominator: den)
    }

    // Копіювання
    func copy(with zone: NSZone? = nil) -> Any {
        return Rational(numerator: numerator, denominator: denominator)
    }

    // Порівняння та еквівалентність
    static func == (lhs: Rational, rhs: Rational) -> Bool {
        return lhs.numerator == rhs.numerator && lhs.denominator == rhs.denominator
    }

    static func < (lhs: Rational, rhs: Rational) -> Bool {
        return lhs.numerator * rhs.denominator < rhs.numerator * lhs.denominator
    }

    override var description: String {
        if denominator == 1 {
            return "\(numerator)"
        }
        return "\(numerator)/\(denominator)"
    }
}