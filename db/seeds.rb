# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
#
#
 exercise_catalog = {
  "Chest" => [
    "Barbell Bench Press",
    "Incline Dumbbell Press",
    "Dumbbell Bench Press",
    "Cable Fly",
    "Dips"
  ],
  "Back" => [
    "Deadlift",
    "Barbell Row",
    "Pull Up",
    "Chin Up",
    "Lat Pulldown",
    "Seated Cable Row"
  ],
  "Shoulders" => [
    "Overhead Press",
    "Dumbbell Shoulder Press",
    "Lateral Raise",
    "Reverse Fly",
    "Face Pull"
  ],
  "Biceps" => [
    "Barbell Curl",
    "Dumbbell Curl",
    "Hammer Curl",
    "Preacher Curl"
  ],
  "Triceps" => [
    "Triceps Pushdown",
    "Skull Crusher",
    "Overhead Triceps Extension"
  ],
  "Quadriceps" => [
    "Barbell Squat",
    "Hack Squat",
    "Leg Press",
    "Leg Extension"
  ],
  "Hamstrings" => [
    "Romanian Deadlift",
    "Seated Leg Curl",
    "Lying Leg Curl"
  ],
  "Glutes" => [
    "Hip Thrust",
    "Glute Bridge"
  ],
  "Calves" => [
    "Standing Calf Raise",
    "Seated Calf Raise"
  ],
  "Abs" => [
    "Cable Crunch",
    "Hanging Leg Raise",
    "Plank"
  ]
}

exercise_catalog.each do |group_name, exercises|
  muscle_group = MuscleGroup.find_or_create_by!(name: group_name)

  exercises.each do |exercise_name|
    Exercise.find_or_create_by!(name: exercise_name) do |exercise|
      exercise.muscle_group = muscle_group
    end
  end
end

puts "Seeded #{MuscleGroup.count} muscle groups"
puts "Seeded #{Exercise.count} exercises"
