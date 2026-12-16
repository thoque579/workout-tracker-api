class WorkoutsController < ApplicationController
  before_action :set_workout, only: [:show, :update]

def index
  render json: Workout.order(created_at: :desc).as_json(
    include: {
      routine: {},
      workout_sets: { include: :exercise }
    }
  )
end

  def show
    render json: @workout.as_json(
      include: {
        routine: {},
        workout_sets: { include: :exercise }
      }
    )
  end

  def create
    workout = Workout.new(workout_params)
    workout.started_at ||= Time.current

    if workout.save
      render json: workout, status: :created
    else
      render json: { errors: workout.errors.full_messages },
             status: :unprocessable_entity
    end
  end

  def update
    @workout.update!(ended_at: Time.current)
    render json: @workout
  end

  private

  def set_workout
    @workout = Workout.find(params[:id])
  end

  def workout_params
    params.require(:workout).permit(:routine_id, :started_at)
  end
end
