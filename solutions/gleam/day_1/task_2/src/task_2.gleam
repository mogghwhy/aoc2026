import gleam/dict.{type Dict}
import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/result
import gleam/string
import simplifile

pub fn main() {
  let assert Ok(contents) = simplifile.read("input.txt")

  let numbers =
    contents
    |> string.split("\n")
    |> list.filter_map(fn(line) {
      line
      |> string.trim
      |> int.parse
      |> result.replace_error(Nil)
    })

  let counts = count_occurrences(numbers)

  let top_three =
    counts
    |> dict.to_list
	|> list.sort(by: compare_least_common)
    //|> list.sort(by: fn(a, b) {
      // Descending by count: compare second values in reverse.
    //  int.compare(b.1, a.1)	  
    //})
    |> list.take(3)

  case top_three {
    [first, second, third] -> {
      let product = first.0 * second.0 * third.0

      io.println(
        "Top 3 numbers: "
        <> int.to_string(first.0)
        <> ", "
        <> int.to_string(second.0)
        <> ", "
        <> int.to_string(third.0),
      )
      io.println("Product: " <> int.to_string(product))
    }
    _ -> io.println("The input file must contain at least 3 numbers.")
  }
}

pub fn count_occurrences(numbers: List(Int)) -> Dict(Int, Int) {
  list.fold(numbers, dict.new(), fn(counts, number) {
    let current = dict.get(counts, number) |> result.unwrap(0)
    dict.insert(counts, number, current + 1)
  })
}

fn compare_least_common(a: #(Int, Int), b: #(Int, Int)) -> order.Order {
  case int.compare(a.1, b.1) {
    order.Eq -> int.compare(a.0, b.0)
    other -> other
  }
} 