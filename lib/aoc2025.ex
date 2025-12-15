defmodule Aoc2025 do
  @moduledoc """
  Documentation for `Aoc2025`.
  """

  @doc """
  Hello world.

  ## Examples

      iex> Aoc2025.hello()
      :world

  """
  def hello do
    lines = File.stream!("./lib/data.txt")

    Enum.reduce(lines, {50, 0}, fn line, {number, password} ->
      line = String.trim(line)
      direction = String.at(line, 0)

      {amount, password} =
        String.slice(line, 1..-1//1) |> Integer.parse() |> elem(0) |> normalize_amount(password)

      new_number =
        case direction do
          "L" -> number - amount
          "R" -> number + amount
        end

      IO.inspect(new_number)

      case new_number do
        current when current < 0 ->
          remaining = 100 + current

          new_password =
            if number == 0 do
              password
            else
              password + 1
            end

          {remaining, new_password}

        current when current > 99 ->
          remaining = current - 100
          {remaining, password + 1}

        current ->
          {current, increment_password(current, password)}
      end
      |> IO.inspect(label: "result")
    end)
  end

  defp normalize_amount(amount, password) when amount > 99 do
    normalize_amount(amount - 100, password + 1)
  end

  defp normalize_amount(amount, password), do: {amount, password}

  defp increment_password(0, password), do: password + 1

  defp increment_password(current, password) do
    password
  end
end
