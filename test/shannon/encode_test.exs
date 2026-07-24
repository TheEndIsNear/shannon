defmodule Shannon.EncodeTest do
  use ExUnit.Case
  alias Shannon.Encode
  doctest Shannon.Encode

  describe "repetition/2" do
    test "successfully encodes the message" do
      m = [1, 1, 0, 0, 1, 0]

      r = Encode.repetition(m)

      assert r == [1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0]
      assert Enum.count(r) == 3 * Enum.count(m)
    end
  end
end
