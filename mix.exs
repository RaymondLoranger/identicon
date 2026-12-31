defmodule Identicon.MixProject do
  use Mix.Project

  def project do
    [
      # Hex package :identicon was already taken...
      app: :identikon,
      version: "0.1.18",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      name: "Identicon",
      source_url: source_url(),
      description: description(),
      package: package(),
      escript: escript(),
      deps: deps(),
      docs: docs()
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: ["README.md"],
      assets: %{"images" => "images"}
    ]
  end

  defp source_url do
    "https://github.com/RaymondLoranger/identicon"
  end

  defp description do
    "Displays an identicon derived from an input string, dimension, and size."
  end

  defp package do
    [
      files: ~w[lib mix.exs README* config/persist*.exs images],
      maintainers: ["Raymond Loranger"],
      licenses: ["MIT"],
      links: %{"GitHub" => source_url()}
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:crypto, :logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:dialyxir, "~> 1.0", only: :dev, runtime: false},
      # See the links at the bottom for why `:egd24` replaces `:egd`...
      # Also, this package could not be published with a GitHub dependency.
      # {:egd, github: "erlang/egd"},
      egd24_dep(),
      {:ex_doc, "~> 0.40", only: :dev, runtime: false},
      {:file_only_logger, "~> 0.2"},
      {:io_ansi_plus, "~> 0.1"},
      {:log_reset, "~> 0.1"},
      {:persist_config, "~> 0.4", runtime: false}
    ]
  end

  defp egd24_dep do
    if Enum.any?(System.argv(), &(&1 in ["hex.build", "hex.publish"])) do
      # To publish...
      {:egd, "~> 0.10.1", hex: :egd24}
    else
      # To compile...
      {:egd, "~> 0.10.1", hex: :egd24, manager: :erlang, compile: command()}
    end
  end

  defp command do
    ~s|elixir -e "#{script()}"|
  end

  defp script do
    "File.mkdir_p!(~s[ebin]); " <>
      "File.cp!(~s[src/egd.app.src], ~s[ebin/egd.app]); " <>
      "files = Path.wildcard(~s[src/*.erl]); " <>
      "{out, 0} = System.cmd(~s[erlc], [~s[+debug_info], ~s[-I], " <>
      "~s[include], ~s[-o], ~s[ebin] | files], stderr_to_stdout: true); " <>
      "IO.write(out)"
  end

  defp escript do
    [
      main_module: Identicon.CLI,
      name: :ic
    ]
  end
end

# https://elixirforum.com/t/error-when-rendring-in-egd-undefinedfunctionerror-function-zlib-crc32-2-is-undefined-or-private/66639

# https://github.com/erlang/egd/pull/1
