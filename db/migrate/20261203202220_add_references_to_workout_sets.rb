class AddReferencesToWorkoutSets < ActiveRecord::Migration[7.2]
  def change
    add_reference :workout_sets, :workout, null: false, foreign_key: true
    add_reference :workout_sets, :exercise, null: false, foreign_key: true
  end
end
