class Exercise < ApplicationRecord
  belongs_to :muscle_group

  has_many :routine_exercises
  has_many :routines, through: :routine_exercises
  has_many :workout_sets

  validates :name, presence: true, uniqueness: true

end
