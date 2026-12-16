class AddNameToMuscleGroups < ActiveRecord::Migration[7.2]
  def change
    add_column :muscle_groups, :name, :string
  end
end
