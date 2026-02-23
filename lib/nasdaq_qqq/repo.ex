defmodule NasdaqQqq.Repo do
  use Ecto.Repo,
    otp_app: :nasdaq_qqq,
    adapter: Ecto.Adapters.Postgres
end
