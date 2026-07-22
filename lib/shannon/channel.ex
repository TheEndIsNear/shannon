defmodule Shannon.Channel do
  def binary_symetric_channe(values, p) do
    values
    |> Enum.map(fn value ->
      if :rand.uniform() > p, do: value, else: 1 - value
    end)
  end
end
