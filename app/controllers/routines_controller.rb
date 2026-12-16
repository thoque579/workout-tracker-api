class RoutinesController < ApplicationController
  before_action :set_routine, only: [:show, :update, :destroy]

  def index
    render json: Routine.all
  end

  def show
    render json: @routine.as_json(
      include: {
        routine_exercises: {
          include: :exercise
        }
      }
    )
  end

  def create
    routine = Routine.new(routine_params)

    if routine.save
      render json: routine, status: :created
    else
      render json: { errors: routine.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    if @routine.update(routine_params)
      render json: @routine
    else
      render json: { errors: @routine.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def destroy
    if @routine.workouts.exists?
      render json: { error: "Routine has workout history" },
             status: :unprocessable_entity
    else
      @routine.destroy!
      head :no_content
    end
  end

  private

  def set_routine
    @routine = Routine.find(params[:id])
  end

  def routine_params
    params.require(:routine).permit(:name)
  end
end
