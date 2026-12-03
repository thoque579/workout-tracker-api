class CreateWorkoutSets < ActiveRecord::Migration[7.2]
  def change
    create_table :workout_sets do |t|
      t.timestamps
    end
  end
end
