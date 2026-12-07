defmodule Advent2026 do
  alias Advent2026.Utils

  @input_path "inputs/"

  def run_day1 do
    alias Advent2026.Day1

    d1_path =
      (@input_path <> "day1.txt")
      |> Utils.read_lines()

    result_p1 =
      d1_path
      |> Day1.run_d1()

    IO.puts("Multiplication of top 3 ids: #{result_p1}")

    result_p2 =
      d1_path
      |> Day1.run_d1(:asc)

    IO.puts("Multiplication of bottom 3 ids: #{result_p2}")
  end
end
