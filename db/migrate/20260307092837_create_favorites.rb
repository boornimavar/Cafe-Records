class CreateFavorites < ActiveRecord::Migration[8.1]
  def change
    create_table :favorites do |t|
      t.bigint :user_id
      t.bigint :cafe_id

      t.timestamps
    end

    add_foreign_key :favorites, :users
    add_foreign_key :favorites, :cafes
  end
end