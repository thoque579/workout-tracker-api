class ExercisesController < ApplicationController


  def index
    exercises = Exercise.includes(:muscle_group)

    if params[:muscle_group_id].present?
      exercises = exercises.where(
        muscle_group_id: params[:muscle_group_id] )
    end

    render json: exercises.as_json(include: :muscle_group)
  end


   def show
    exercise = Exercise.find(params[:id])
    render json: exercise.as_json(include: :muscle_group)
  end

  

  
end
