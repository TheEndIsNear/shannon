defmodule Shannon.DecodeTest do
  use ExUnit.Case
  alias Shannon.Encode
  alias Shannon.Decode
  
  doctest Shannon.Decode

  describe "repetition/2" do
    test "sucessfully returns the original value" do
      m = [1, 1, 0, 0, 1, 0]

      r = Encode.repetition(m) |> Decode.repetition()

      assert m == r
    end

    test "decodes to a single digit as expected" do
      codes = [
        %{input: [0, 0, 0], expected: [0]},
        %{input: [0, 0, 1], expected: [0]},
        %{input: [0, 1, 0], expected: [0]},
        %{input: [1, 0, 0], expected: [0]},
        %{input: [0, 1, 1], expected: [1]},
        %{input: [1, 0, 1], expected: [1]},
        %{input: [1, 1, 0], expected: [1]},
        %{input: [1, 1, 1], expected: [1]}
      ]

      for %{input: m, expected: r} <- codes do
        d = Decode.repetition(m)
        assert d == r
      end
    end
  end
end
