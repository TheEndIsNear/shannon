defmodule ShannonTest do
  use ExUnit.Case
  doctest Shannon

  test "greets the world" do
    assert Shannon.hello() == :world
  end
end
