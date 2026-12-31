defmodule Identicon.Image do
  @moduledoc """
  Creates an image struct to be converted into an identicon.

  The image struct contains the fields:

    - `input`
    - `dimension`
    - `size`
    - `chunk_size`
    - `square_size`
    - `bytes_length`
    - `hash_algo`
    - `bytes`
    - `color`
    - `background`
    - `indexes`
    - `squares`

  representing the properties of an identicon image.
  """

  alias __MODULE__
  alias __MODULE__.Builder

  @typedoc "Supported cryptographic hash algorithm"
  @type hash_algo :: :md5 | :sha | :sha224 | :sha256 | :sha384 | :sha512

  @typedoc "RGB color tuple"
  @type color :: {byte, byte, byte} | {}

  @enforce_keys [:input, :dimension, :size]
  defstruct input: "",
            dimension: 5,
            size: 250,
            chunk_size: round(5 / 2),
            square_size: round(250 / 5),
            bytes_length: round(5 / 2) * 5,
            hash_algo: :md5,
            bytes: [],
            color: {},
            background: {},
            indexes: [],
            squares: []

  @typedoc "An image struct"
  @type t :: %Image{
          # Input string to be hashed...
          input: String.t(),
          # Number of squares across and down...
          dimension: pos_integer,
          # Width and height of the identicon in pixels...
          size: pos_integer,
          # Number of digest bytes per chunk...
          chunk_size: pos_integer,
          # Size of each square in pixels...
          square_size: pos_integer,
          # Number of digest bytes...
          bytes_length: pos_integer,
          # Hash algorithm...
          hash_algo: hash_algo,
          # Digest bytes...
          bytes: [byte],
          # Foreground color...
          color: color,
          # Background color...
          background: color,
          # Indexes of colored squares...
          indexes: [Builder.square_index()],
          # Corners (top-left and bottom-right) of colored squares...
          squares: [Builder.square()]
        }

  @doc """
  Creates an image struct from the given `input`, `dimension`, and `size`.

  ## Examples

      iex> alias Identicon.Image
      iex> image = Image.new("Je ne sais quoi", 5, 250)
      iex> {image.dimension, image.size} == {5, 250} and is_struct(image, Image)
      true
  """
  @spec new(String.t(), pos_integer, pos_integer) :: t
  def new(input, dimension, size) do
    %Image{input: input, dimension: dimension, size: size}
    |> set_chunk_size()
    |> set_square_size()
    |> set_bytes_length()
    |> set_hash_algo()
    |> set_bytes()
    |> set_color()
    |> set_background()
    |> Builder.derive_indexes()
    |> Builder.derive_squares()
  end

  ## Private functions

  @spec set_chunk_size(t) :: t
  defp set_chunk_size(%Image{dimension: dimension} = image) do
    %{image | chunk_size: round(dimension / 2)}
  end

  @spec set_square_size(t) :: t
  defp set_square_size(%Image{dimension: dimension, size: size} = image) do
    %{image | square_size: round(size / dimension)}
  end

  @spec set_bytes_length(t) :: t
  defp set_bytes_length(%Image{dimension: dim, chunk_size: chunk_size} = img) do
    %{img | bytes_length: round(chunk_size * dim)}
  end

  @spec set_hash_algo(t) :: t
  defp set_hash_algo(%Image{dimension: 5, bytes_length: 15} = image) do
    # :md5 always returns 16 bytes...
    %{image | hash_algo: :md5}
  end

  defp set_hash_algo(%Image{dimension: 6, bytes_length: 18} = image) do
    # :sha always returns 20 bytes...
    %{image | hash_algo: :sha}
  end

  defp set_hash_algo(%Image{dimension: 7, bytes_length: 28} = image) do
    # :sha224 always returns 28 bytes...
    %{image | hash_algo: :sha224}
  end

  defp set_hash_algo(%Image{dimension: 8, bytes_length: 32} = image) do
    # :sha256 always returns 32 bytes...
    %{image | hash_algo: :sha256}
  end

  defp set_hash_algo(%Image{dimension: 9, bytes_length: 45} = image) do
    # :sha384 always returns 48 bytes...
    %{image | hash_algo: :sha384}
  end

  defp set_hash_algo(%Image{dimension: 10, bytes_length: 50} = image) do
    # :sha512 always returns 64 bytes...
    %{image | hash_algo: :sha512}
  end

  @spec set_bytes(t) :: t
  defp set_bytes(
         %Image{
           input: input,
           bytes_length: bytes_length,
           hash_algo: hash_algo
         } = image
       ) do
    bytes = :crypto.hash(hash_algo, input) |> :binary.bin_to_list()
    %{image | bytes: Enum.take(bytes, bytes_length)}
  end

  @spec set_color(t) :: t
  defp set_color(%Image{bytes: [r, g, b | _tail]} = image) do
    %{image | color: {r, g, b}}
  end

  @spec set_background(t) :: t
  defp set_background(%Image{color: {r, g, b}} = image) do
    # Find the complementary color...
    %{image | background: {255 - r, 255 - g, 255 - b}}
  end
end
