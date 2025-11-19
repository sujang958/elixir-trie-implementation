defmodule Trie do
  defstruct end_of_word: false, children: %{}

  @type t :: %Trie{
          end_of_word: boolean(),
          children: %{optional(String.t()) => t}
        }

  @spec new() :: t()
  def new(), do: %Trie{}

  @spec insert(t(), String.t()) :: t()
  def insert(trie, ""), do: %{trie | end_of_word: true}

  def insert(%Trie{} = trie, word) when is_binary(word) do
    [head | tail] = String.graphemes(word)
    child = Map.get(trie.children, head, Trie.new())
    updated_child = insert(child, Enum.join(tail))
    %{trie | children: Map.put(trie.children, head, updated_child)}
  end

  @spec autocomplete(t(), String.t()) :: [String.t()]
  def autocomplete(%Trie{} = trie, prefix) do
    case follow_prefix(trie, String.graphemes(prefix)) do
      nil -> []
      node -> collect_words(node, prefix)
    end
  end

  @spec follow_prefix(t(), [String.t()]) :: t() | nil
  defp follow_prefix(trie, []), do: trie

  defp follow_prefix(%Trie{} = trie, [head | tail]) do
    case Map.get(trie.children, head) do
      nil -> nil
      child -> follow_prefix(child, tail)
    end
  end

  @spec collect_words(t(), String.t()) :: [String.t()]
  defp collect_words(%Trie{} = trie, prefix) do
    words =
      trie.children
      |> Enum.flat_map(fn {char, child} ->
        collect_words(child, prefix <> char)
      end)

    if trie.end_of_word,
      do: [prefix | words],
      else: words
  end
end
