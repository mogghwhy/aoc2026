import gleam/dict
import task_1

pub fn count_occurrences_test() {
  let counts = task_1.count_occurrences([1, 2, 2, 3,3,3])

  let assert Ok(3) = counts |> dict.get(3)
}