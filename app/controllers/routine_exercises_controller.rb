class RoutineExercisesController < ApplicationController
  before_action :set_routine
  before_action :set_routine_exercise, only: [:update, :destroy]

  def create
    routine_exercise = @routine.routine_exercises.new(
      routine_exercise_params
    )

    if routine_exercise.save
      render json: routine_exercise, status: :created
    else
      render json: { errors: routine_exercise.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    if @routine_exercise.update(routine_exercise_params)
      render json: @routine_exercise
    else
      render json: { errors: @routine_exercise.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def destroy
    @routine_exercise.destroy!
    head :no_content
  end

  private

  def set_routine
    @routine = Routine.find(params[:routine_id])
  end

  def set_routine_exercise
    @routine_exercise = @routine.routine_exercises.find(params[:id])
  end

  def routine_exercise_params
    params.require(:routine_exercise).permit(
      :exercise_id,
      :position,
      :target_sets,
      :target_reps
    )
  end
end
