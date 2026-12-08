import Foundation

    let filePath = "./input.txt"
    var frequencyDict: [Int: Int] = [:]

    if let fileContents = try? String(contentsOfFile: filePath, encoding: .utf8) {
        let lines = fileContents.components(separatedBy: .newlines)

        for line in lines {
            if let number = Int(line) {
                if let currentCount = frequencyDict[number] {
                    frequencyDict[number] = currentCount + 1
                } else {
                    frequencyDict[number] = 1
                }
            }
        }
        var product = 1
        let sortedByValue = frequencyDict.sorted {$0.value > $1.value}

        for item in sortedByValue.prefix(3){
            product *= item.key
        }
        print(product)

        product = 1
        for item in sortedByValue.reversed().prefix(3) {
            product *= item.key
        }
        print(product)
    }
