defmodule Shannon.Encode do
  def repetition(values, n \\ 3) do
    values
    |> Enum.map(&List.duplicate(&1, n))
    |> List.flatten()
  end
end
