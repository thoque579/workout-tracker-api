class AddFieldsToWorkoutSets < ActiveRecord::Migration[7.2]
  def change
    add_column :workout_sets, :set_number, :integer
    add_column :workout_sets, :weight, :decimal
    add_column :workout_sets, :reps, :integer
  end
end
