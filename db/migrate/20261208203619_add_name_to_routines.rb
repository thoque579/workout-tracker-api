class AddNameToRoutines < ActiveRecord::Migration[7.2]
  def change
    add_column :routines, :name, :string
  end
end
