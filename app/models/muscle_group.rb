class MuscleGroup < ApplicationRecord
   has_many :exercises

  validates :name, presence: true, uniqueness: true
end
