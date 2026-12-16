class WorkoutSet < ApplicationRecord
  belongs_to :workout
  belongs_to :exercise

  validates :weight, numericality: { greater_than_or_equal_to: 0 }

  validates :reps, :set_number,
            numericality: { only_integer: true, greater_than: 0 }
end
