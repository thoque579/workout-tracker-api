class Workout < ApplicationRecord
 belongs_to :routine

  has_many :workout_sets, dependent: :destroy
  has_many :exercises, -> { distinct }, through: :workout_sets
end
