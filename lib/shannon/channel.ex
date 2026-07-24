defmodule Shannon.Channel do
  @moduledoc """
  Module for code related with different kinds of channels for sending data. 
  """

  @doc """
  A binary symetric channel, where a 0 will flip to a 1 with a probability of p,
  and a 1 will flip to a 0 with a probability of p.

  P is a probability value of between 0 and 1.
  """

  @spec binary_symetric_channel(list(), float()) :: list() | {:error, :p_must_be_between_0_and_1}
  def binary_symetric_channel(values, p) when p <= 1 and p >= 0 do
    values
    |> Enum.map(fn value ->
      if :rand.uniform() > p, do: value, else: 1 - value
    end)
  end

  def binary_symetric_channel(_, _), do: {:error, :p_must_be_between_0_and_1}
end
