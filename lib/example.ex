defmodule Membership do
  defstruct [:type, :price]
end

defmodule User do
  defstruct [:name, :membership]
end

defmodule Example do
  use Application

  @x 5

  def start(_type, _args) do
    Example.main
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def sum_and_average(numbers) do
    sum = Enum.sum(numbers)
    average = sum / Enum.count(numbers)
    {sum, average}
  end

  def print_numbers(numbers) do
    numbers |> Enum.join(" ") |> IO.puts()
  end

  def get_numbers_from_user do
    IO.puts("Enter numbers seperated by spaces: ")
    user_input = IO.gets("") |> String.trim()
    String.split(user_input, " ") |> Enum.map(&String.to_integer/1)
  end

  def main do
    # correct = :rand.uniform(11) -1
    # guessing_game(correct)

    grades = [25,50,75,100]
    new = for n <- grades, do: n+5

    IO.inspect(new)

    new = new ++[125]
    new = new ++[150, 175]
    final = [5 | new]
    IO.inspect(final)
    even = for n <- final , rem(n,2) == 0, do: n
    IO.inspect(even)

    numbers = ["1","2","3","4","5"]
    result = Enum.map(numbers, &String.to_integer/1)
    ans = sum_and_average(result)
    IO.inspect(ans)
    print_numbers(result)

    numbers = get_numbers_from_user()
    print_numbers(numbers)
    {sum,average} = sum_and_average(numbers)
    IO.puts("Sum: #{sum} Average: #{average}")

    # guess = IO.gets("Guess a number between 0 and 10: ") |> String.trim()
    # if String.to_integer(guess) == correct do
      # IO.puts("You win!")
    # else
      # IO.puts("You lose!")
    # end
    # IO.puts("You guessed #{guess}, correct was #{correct}")

    # name = "John"
    # status = Enum.random([:gold, :silver])
    # IO.puts("This\nis\nme")
    # IO.puts("#{?A} #{?m}")

    # case status do
    #   :gold -> IO.puts("Hello, welcome to the gold tier lounge, #{name}")
    #   :silver ->IO.puts("Hello, welcome to the silver tier lounge, #{name}")
    #   _ ->IO.puts("You are not allowed to be here, #{name}")
    # end

    # if status === :gold do
    #   IO.puts("Hello, welcome to the gold tier lounge, #{name}")
    # else
    #   IO.puts("You are not allowed to be here, #{name}")
    # end
    # IO.puts(@x)
    # IO.puts(:"hello world")

    # time = Time.new!(16,30,0,0)
    # date = Date.new!(2025,8,4)
    # date_time = DateTime.new!(date,time)
    # IO.puts(date_time.year)
    # IO.inspect(date_time)

    # Example.findTimeUntilNewYear()
    # Example.tup()
  end

  def guessing_game(correct) do
    guess = IO.gets("Guess a number between 0 and 10: ") |> String.trim() |> Integer.parse()

    case guess do
      {result, _} ->
        if result == correct do
          IO.puts("You win!")
        else
          if result > correct do
            IO.puts(:"Lower")
          else
            IO.puts(:"Higher")
          end
          guessing_game(correct)
        end

      :error -> IO.puts("Something went wrong")
    end
  end

  def tup do

    gold_membership = %Membership{type: :gold, price: 25}
    silver_membership = %Membership{type: :silver, price: 20}
    bronze_membership = %Membership{type: :bronze, price: 15}
    none_membership = %Membership{type: :none, price: 0}

    memberships = {:bronze, :silver}
    memberships = Tuple.insert_at(memberships, 2, :gold)
    IO.inspect(memberships)

    prices = {5,10,15}
    avg = Tuple.sum(prices) / tuple_size(prices)
    IO.puts(avg)

    IO.puts("Average price from #{elem(memberships,0)} #{elem(memberships, 1)} #{elem(memberships,2)} is #{avg} ")

    # memberships =  %{
    #   gold: :gold,
    #   silver: :silver,
    #   bronze: :bronze,
    #   none: :none
    # }

    # prices = %{
    #   gold: 25,
    #   silver: 20,
    #   bronze: 15,
    #   none: 0
    # }

    users = [
      %User{name: "John", membership: gold_membership},
      %User{name: "Ezra", membership: gold_membership},
      %User{name: "Irene", membership: silver_membership}
    ]

    Enum.each(users, fn %User{name: name, membership: membership} ->
      IO.puts("#{name} has a #{membership.type} membership paying $#{membership.price}.")
    end )



  end

  def findTimeUntilNewYear do
    time = DateTime.new!(Date.new!(2026,1,1), Time.new!(0,0,0,0))
    time_till = DateTime.diff(time, DateTime.utc_now())
    days = div(time_till,86400)
    hours = div(rem(time_till,86400), 60*60)
    mins = div(rem(time_till, 60*60),60)
    seconds = rem(time_till, 60)
    IO.puts("Time until new year: #{days} days, #{hours} hours, #{mins} minutes, #{seconds} seconds")
  end
end
