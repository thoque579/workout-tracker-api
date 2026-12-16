class AddRoutineToWorkouts < ActiveRecord::Migration[7.2]
  def change
    add_reference :workouts, :routine, null: false, foreign_key: true
  end
end
