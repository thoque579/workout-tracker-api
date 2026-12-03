class CreateRoutineExercises < ActiveRecord::Migration[7.2]
  def change
    create_table :routine_exercises do |t|
      t.timestamps
    end
  end
end
