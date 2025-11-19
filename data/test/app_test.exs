defmodule AppTest do
  use ExUnit.Case
  doctest Trie

  test "kill myself bro i spent 4+ hours on this simple asf shit" do
    Trie.new()
    |> Trie.insert("hello")
    |> Trie.insert("hey")
    |> Trie.insert("heya")
    |> Trie.insert("heyy")
    |> Trie.insert("hi")
    |> Trie.autocomplete("he")
    |> IO.inspect(label: "Autocomplete results")

    Trie.new()
    |> Trie.insert("가루삼겹살")
    |> Trie.insert("가루바나나")
    |> Trie.insert("갈비탕")
    |> Trie.insert("가끔씩툭하고러시아어로부끄러워하는옆자리의아랴양")
    |> Trie.insert("치킨먹고싶다#고추바사삭")
    |> Trie.autocomplete("가")
    |> IO.inspect(label: "Autocomplete results")

    assert 1 == 1
  end
end
