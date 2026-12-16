class AddReferencesToRoutineExercises < ActiveRecord::Migration[7.2]
  def change
    add_reference :routine_exercises, :routine, null: false, foreign_key: true
    add_reference :routine_exercises, :exercise, null: false, foreign_key: true
  end
end
