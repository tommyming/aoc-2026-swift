import Algorithms

struct Day01: AdventDay {
  // Save your data in a corresponding text file in the `Data` directory.
  var data: String

  // Splits input data into its component parts and convert from string.
  var entities: [[Int]] {
    data.split(separator: "\n\n").map {
      $0.split(separator: "\n").compactMap { Int($0) }
    }
  }

  // Replace this with your solution for the first part of the day's challenge.
  func part1() -> Any {
    var idDict: [Int: Int] = [:]
    var result: Int = 0
    // data entry.
    for entity in entities.first! {
        idDict[entity, default: 0] += 1
    }
    let top3Keys = idDict.sorted { $0.value > $1.value }.prefix(3).map { $0.key }
    result = top3Keys.reduce(1, *)
    return result > 1 ? result : 0
  }

  // Replace this with your solution for the second part of the day's challenge.
  func part2() -> Any {
    var idDict: [Int: Int] = [:]
    var result: Int = 0
    // data entry.
    for entity in entities.first! {
        idDict[entity, default: 0] += 1
    }
    let top3Keys = idDict.sorted { $0.value < $1.value }.prefix(3).map { $0.key }
    result = top3Keys.reduce(1, *)
    return result > 1 ? result : 0
  }
}