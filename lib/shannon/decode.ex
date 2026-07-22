defmodule Shannon.Decode do
  def repetition(values, n) do
    values
    |> Enum.chunk_every(n)
    |> Enum.map(fn chunk ->
      sum = Enum.sum(chunk)
      if sum > n / 2, do: 1, else: 0
    end)
  end
end
