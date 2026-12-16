class Routine < ApplicationRecord
 has_many :routine_exercises, dependent: :destroy
  has_many :exercises, through: :routine_exercises
  has_many :workouts

  validates :name, presence: true
end
