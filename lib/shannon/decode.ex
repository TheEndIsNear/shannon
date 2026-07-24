defmodule Shannon.Decode do
  @moduledoc """
  Module for handling all of the decoding functions.
  """
  @doc """
  Simple repetition decoder with a default value of 3.

  ## Example
    iex> Shannon.Decode.repetition([0,0,0])
    [0]
  """
  @spec repetition(list(), integer()) :: list()
  def repetition(values, n \\ 3) do
    values
    |> Enum.chunk_every(n)
    |> Enum.map(fn chunk ->
      sum = Enum.sum(chunk)
      if sum > n / 2, do: 1, else: 0
    end)
  end
end
