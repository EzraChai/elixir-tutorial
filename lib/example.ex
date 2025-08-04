defmodule Example do
  use Application

  @x 5

  def start(_type, _args) do
    Example.main
    Supervisor.start_link([], strategy: :one_for_one)
  end

  def main do
    name = "John"
    status = Enum.random([:gold, :silver])
    IO.puts("This\nis\nme")
    IO.puts("#{?A} #{?m}")

    case status do
      :gold -> IO.puts("Hello, welcome to the gold tier lounge, #{name}")
      :silver ->IO.puts("Hello, welcome to the silver tier lounge, #{name}")
      _ ->IO.puts("You are not allowed to be here, #{name}")
    end

    if status === :gold do
      IO.puts("Hello, welcome to the gold tier lounge, #{name}")
    else
      IO.puts("You are not allowed to be here, #{name}")
    end
    IO.puts(@x)
    IO.puts(:"hello world")

    time = Time.new!(16,30,0,0)
    date = Date.new!(2025,8,4)
    date_time = DateTime.new!(date,time)
    IO.puts(date_time.year)
    IO.inspect(date_time)

    Example.findTimeUntilNewYear()
    Example.tup()
  end

  def tup do
    memberships = {:bronze, :silver}
    memberships = Tuple.insert_at(memberships, 2, :gold)
    IO.inspect(memberships)

    prices = {5,10,15}
    avg = Tuple.sum(prices) / tuple_size(prices)
    IO.puts(avg)

    IO.puts("Average price from #{elem(memberships,0)} #{elem(memberships, 1)} #{elem(memberships,2)} is #{avg} ")

    users = [
      {"John", :gold},{"Ezra", :gold},{"Irene", :silver}
    ]

    Enum.each(users, fn{name, membership} ->
      IO.puts("#{name} has a #{membership} membership.")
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
