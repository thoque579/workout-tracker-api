class AddStartedAtAndEndedAtToWorkout < ActiveRecord::Migration[7.2]
  def change
    add_column :workouts, :started_at, :datetime
    add_column :workouts, :ended_at, :datetime
  end
end
