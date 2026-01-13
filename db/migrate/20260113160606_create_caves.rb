class CreateCaves < ActiveRecord::Migration[8.1]
  def change
    create_table :cafes do |t|
      t.string :name
      t.decimal :rating
      t.time :opening_time
      t.time :closing_time
      t.string :address

      t.timestamps
    end
  end
end
