class WorkoutSetsController < ApplicationController
  before_action :set_workout
  before_action :set_workout_set, only: [:update, :destroy]

  def create
    workout_set = @workout.workout_sets.new(workout_set_params)

    if workout_set.save
      render json: workout_set, status: :created
    else
      render json: { errors: workout_set.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    if @workout_set.update(workout_set_params)
      render json: @workout_set
    else
      render json: { errors: @workout_set.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def destroy
    @workout_set.destroy!
    head :no_content
  end

  private

  def set_workout
    @workout = Workout.find(params[:workout_id])
  end

  def set_workout_set
    @workout_set = @workout.workout_sets.find(params[:id])
  end

  def workout_set_params
    params.require(:workout_set).permit(
      :exercise_id,
      :set_number,
      :weight,
      :reps
    )
  end
end
