class RoutineExercise < ApplicationRecord
  belongs_to :routine
  belongs_to :exercise

  validates :position, :target_sets, :target_reps,
            numericality: { only_integer: true, greater_than: 0 }

  validates :exercise_id, uniqueness: { scope: :routine_id }
end
