defmodule Shannon.DecodeTest do
  use ExUnit.Case
  alias Shannon.Encode
  alias Shannon.Decode

  describe "repetition/2" do
    test "sucessfully returns the original value" do
      m = [1, 1, 0, 0, 1, 0]

      r = Encode.repetition(m) |> Decode.repetition()

      assert m == r
    end
  end
end
