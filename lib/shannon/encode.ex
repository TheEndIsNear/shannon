defmodule Shannon.Encode do
  @moduledoc """
  Contains functions for various encoders for improving signal transmissions in a noisy channel.
  """

  @doc """
  Simple repetition encoder that by default will use 3 bits to encode a single bit value.

  ## Example
    iex> Shannon.Encode.repetition([0])
    [0, 0, 0]
  """
  def repetition(values, n \\ 3) do
    values
    |> Enum.map(&List.duplicate(&1, n))
    |> List.flatten()
  end
end
