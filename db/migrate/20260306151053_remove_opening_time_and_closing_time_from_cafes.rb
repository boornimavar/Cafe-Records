class RemoveOpeningTimeAndClosingTimeFromCafes < ActiveRecord::Migration[8.1]
  def change
    remove_column :cafes, :opening_time, :string
    remove_column :cafes, :closing_time, :string
  end
end
