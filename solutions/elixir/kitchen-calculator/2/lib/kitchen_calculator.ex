defmodule KitchenCalculator do
  @ml_per %{
    milliliter: 1,
    teaspoon: 5,
    tablespoon: 15,
    fluid_ounce: 30,
    cup: 240
  }

  def get_volume({_unit, quantity}), do: quantity

  def to_milliliter({unit, quantity}) do
    {:milliliter, quantity * @ml_per[unit]}
  end

  def from_milliliter({:milliliter, quantity}, unit) do
    {unit, quantity / @ml_per[unit]}
  end

  def convert(volume, unit) do 
    to_milliliter(volume) |> from_milliliter(unit)
  end
end
