class AddMuscleGroupsForeignKeyToExercises < ActiveRecord::Migration[7.2]
  def change
  add_reference :exercises, :muscle_group,
                    null: false, foreign_key: true
  end
end
