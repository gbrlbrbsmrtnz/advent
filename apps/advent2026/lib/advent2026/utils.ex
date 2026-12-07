defmodule Advent2026.Utils do
  @spec read_lines(String.t()) :: Enumerable.t(String.t())
  def read_lines(path) do
    neq_empty = fn st -> st != "" end

    path
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.filter(neq_empty)
  end
end
