import gleam/dict
import task_2

pub fn count_occurrences_test() {
  let counts = task_2.count_occurrences([1, 2, 2, 3])

  let assert Ok(2) = counts |> dict.get(2)
}