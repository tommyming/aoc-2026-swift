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
    // TODO: update
    return 0
  }
}