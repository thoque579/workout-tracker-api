class AddFieldsToRoutineExercises < ActiveRecord::Migration[7.2]
  def change
    add_column :routine_exercises, :position, :integer
    add_column :routine_exercises, :target_sets, :integer
    add_column :routine_exercises, :target_reps, :integer
  end
end
