class CreateMuscleGroups < ActiveRecord::Migration[7.2]
  def change
    create_table :muscle_groups do |t|
      t.timestamps
    end
  end
end
