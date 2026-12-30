defmodule Identicon.Log do
  @moduledoc "Logs identicon events and test assertions."

  use File.Only.Logger

  require Logger

  info :identicon_displayed, {{base_name, directory, open_with, span}, env} do
    """
    \nIdenticon in file "#{base_name}" displayed for #{span} s...
    • Directory: #{inspect(directory) |> maybe_break(13)}
    • Command: #{open_with}...
    #{from(env, __MODULE__)}\
    """
  end

  debug :assert_banana_color, {color, env} do
    """
    \nAsserting 'banana' is an image struct having field color...
    • Color: #{inspect(color) |> maybe_break(9)}
    #{from(env, __MODULE__)}\
    """
  end

  debug :assert_banana_indexes, {indexes, env} do
    """
    \nAsserting 'banana' is an image struct having field indexes...
    • Indexes: #{inspect(indexes) |> maybe_break(11)}
    #{from(env, __MODULE__)}\
    """
  end

  debug :assert_banana_struct, {image, env} do
    """
    \nAsserting 'banana' is an image struct...
    • Image: #{inspect(image) |> maybe_break(9)}
    #{from(env, __MODULE__)}\
    """
  end

  # Log to both log files and console...

  def error(:cannot_write, {{base_name, directory, reason}, env}) do
    Logger.error("""
    \nCannot write identicon to file "#{base_name}"...
    • Directory: #{inspect(directory) |> maybe_break(13)}
    • Reason: #{"'#{:file.format_error(reason)}'" |> maybe_break(10)}
    #{from(env, __MODULE__)}\
    """)
  end
end
