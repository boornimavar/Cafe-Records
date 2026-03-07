class AddColumnAreaAndDescriptionToCafes < ActiveRecord::Migration[8.1]
  def change
    add_column :cafes, :area, :string
    add_column :cafes, :description, :string
  end
end
