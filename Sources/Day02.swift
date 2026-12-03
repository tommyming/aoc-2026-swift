import Algorithms

var pattern = Array("roygbv")

struct Day02: AdventDay {
  // Save your data in a corresponding text file in the `Data` directory.
  var data: String

  // Replace this with your solution for the first part of the day's challenge.
  func part1() -> Any {
    var result = 0
    var patternStartIndex = 0

    for target in data {
      pattern.rotate(toStartAt: patternStartIndex) // rotate the array to the desired starting position.
      let resumed = pattern.cycled() // circular array from the algorithms library, which rotates to the beginning of the array. 
      for (index, patternChar) in resumed.enumerated() where index > 0 { // index must be > 0, to handle duplicaate path and avoid counting the same position.
        if patternChar == target {
          result += index // no need a separate count, just ensure the the result is accumulative.
          patternStartIndex = index % pattern.count 
          break
        }
      }
    }

    return result
  }

  // Replace this with your solution for the second part of the day's challenge.
  func part2() -> Any {
    // additional difficulty, I need to rearrange the program to let the program reach the furthest position possible.
    // I need to sort the string first, to ensure the furthest positions are reached in the correct order.
    var result = 0
    var patternStartIndex = 0
    let sortedData = data.sorted() // sort the input string to ensure the furthest positions are reached in the correct order.

    for target in sortedData {
      pattern.rotate(toStartAt: patternStartIndex) // rotate the array to the desired starting position.
      let resumed = pattern.cycled() // circular array from the algorithms library, which rotates to the beginning of the array. 
      for (index, patternChar) in resumed.enumerated() where index > 0 { // index must be > 0, to handle duplicaate path and avoid counting the same position.
        if patternChar == target {
          result += index // no need a separate count, just ensure the the result is accumulative.
          patternStartIndex = index % pattern.count 
          break
        }
      }
    }

    return result
  }
  
  /// This is a optional part 3, with some kind of tricky, optimized approach to reach the furthest positions possible.
  /// This thinks like furthest distance in reverse order starting from the 2nd element.
  /// This ensures that the colors are processed in the optimal order for maximum distance.
  /// r must be 6 from the very beginning, then we will put v as it is the last element of the pattern.
  /// orignal approach works, but this customized order can help more on edge-cases. /// 
  func part3() -> Any {
    // Group identical colors, start with 'r' (+6 from initial 'r'), then step backward along roygbv.
    let optimalOrder: [Character] = ["r", "v", "b", "g", "y", "o"]
    let orderRank = Dictionary(uniqueKeysWithValues: optimalOrder.enumerated().map { ($1, $0) })
    let optimalData = data
      .filter { orderRank[$0] != nil }
      .sorted { orderRank[$0]! < orderRank[$1]! }

    var localPattern = Array("roygbv")
    var result = 0
    var patternStartIndex = 0

    for target in optimalData {
      localPattern.rotate(toStartAt: patternStartIndex)
      let resumed = localPattern.cycled()
      for (index, patternChar) in resumed.enumerated() where index > 0 {
        if patternChar == target {
          result += index
          patternStartIndex = index % localPattern.count
          break
        }
      }
    }

    return result
  }
}