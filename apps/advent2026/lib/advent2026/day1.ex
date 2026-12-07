defmodule Advent2026.Day1 do
  @spec run_d1(Enumerable.t(String.t()), :desc | :asc) :: integer()
  def run_d1(file_stream, sorter \\ :desc) do
    id_mapping =
      file_stream
      |> Enum.reduce(
        %{},
        fn line, acc ->
          id = String.to_integer(line)
          Map.update(acc, id, 1, &(&1 + 1))
        end
      )

    # top 3 keys multiplication 
    id_mapping
    |> Enum.sort_by(fn {_key, val} -> val end, sorter)
    |> Enum.take(3)
    |> Enum.map(fn {key, _val} -> key end)
    |> Enum.reduce(fn x, acc -> x * acc end)
  end
end
