import Foundation
func subtractDecimalFractions(_ first: Float, //функция для вычитания десятичных дробей
                              _ second: Float) -> Float {
    return first - second
}
struct Fraction { //структура для обыкновенных дробей
    var numerator: Int
    var denominator: Int
}
func gcd(_ a: Int, _ b: Int) -> Int { //функция наибольшего общего делителя для сокращения обыкновенной дроби
    var x = abs(a)
    var y = abs(b)

    while y != 0 {
        let remainder = x % y
        x = y
        y = remainder
    }

    return x
}
func subtractFractions(_ first: Fraction, //функция для вычитания обыкновенных дробей
                       _ second: Fraction) -> Fraction {
    let numerator = first.numerator * second.denominator
        - second.numerator * first.denominator

    let denominator = first.denominator * second.denominator

    let divisor = gcd(numerator, denominator)

    var resultNumerator = numerator / divisor
    var resultDenominator = denominator / divisor

    if resultDenominator < 0 {
        resultNumerator = -resultNumerator
        resultDenominator = -resultDenominator
    }

    return Fraction(
        numerator: resultNumerator,
        denominator: resultDenominator
    )
}
func octalToBinary(_ octal: String) -> String? { //функция для перевода из 8ричной в 10ричную систему счисления
    guard !octal.isEmpty else { return nil } //проверка на то чтобы строка не была пустой

    let digits: [Character: String] = [ //список для перевода
        "0": "000", "1": "001", "2": "010", "3": "011",
        "4": "100", "5": "101", "6": "110", "7": "111"
    ]

    var binary = ""
    for digit in octal {
        guard let bits = digits[digit] else { return nil }
        binary += bits
    }

    while binary.count > 1 && binary.first == "0" { //удаление ненужного илит ненужных нулей в начале
        binary.removeFirst()
    }
    return binary
}
func readFloat(_ prompt: String) -> Float { //праильное чтение типа float
    while true {
        print(prompt, terminator: "")

        if let input = readLine(), //проверка на то чтобы строка не была пустой
           let value = Float(input) { //проверка на правильную конвертацию из string в float
            return value
        }

        print("Ошибка: введите корректное число")
    }
}
func readInteger(_ prompt: String) -> Int { //праильное чтение типа int
    while true {
        print(prompt, terminator: "")

        if let input = readLine(),
           let value = Int(input) {
            return value
        }

        print("Ошибка: введите целое число")
    }
}
func readFraction(_ name: String) -> Fraction { //чтение обыкновенной дроби
    while true {
        print("Введите дробь \(name):")
        let numerator = readInteger("Числитель: ")
        let denominator = readInteger("Знаменатель: ")

        if denominator == 0 {
            print("Ошибка: знаменатель не может быть нулем")
            continue
        }

        return Fraction(
            numerator: numerator,
            denominator: denominator
        )
    }
}
func readOctal() -> String { //чтение числа и проверка цифр на диапозон (1, 7)
    while true {
        print("Введите натуральное число в восьмеричной системе: ", terminator: "")
        let input = (readLine() ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        if let result = octalToBinary(input), result != "0" {
            return input
        }
        print("Ошибка: Число должно состоять только из цифр от 0 до 7")
    }
}
func main() {
    while true {
        print("""
        Меню: 
         1. Перевод из восьмеричной системы в двоичную
         2. Вычитание десятичных дробей
         3. Вычитание обыкновенных дробей
         0. Выход
        """)

        let choice = readInteger("Выберите действие: ")

        switch choice {
        case 1:
            let octal = readOctal()
            if let binary = octalToBinary(octal) {
                print("Результат: \(octal) = \(binary)")
            }
        case 2:
            let first = readFloat("Первое число: ")
            let second = readFloat("Второе число: ")

            let result = subtractDecimalFractions(
                first, second
            )
            print("Результат: \(result)")
        case 3:
            let first = readFraction("1")
            let second = readFraction("2")
            let result = subtractFractions(first, second)
            print(
                "Результат: \(result.numerator)/\(result.denominator)"
            )
        case 0:
            print("Программа завершена")
            return
        default:
            print("Ошибка: выберите число от 0 до 3")
        }
    }
}
main() //вызов меню