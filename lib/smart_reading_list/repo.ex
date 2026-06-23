defmodule SmartReadingList.Repo do
  use Ecto.Repo,
    otp_app: :smart_reading_list,
    adapter: Ecto.Adapters.Postgres
end
