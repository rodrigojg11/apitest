class Api::V1::TasksController < ApplicationController
before_action :authenticate_user!, only: %i[show create update]
  def index
    @tasks = Task.all
    render json: @tasks
  end

  def show
    @task = Task.find(params[:id])
    render json: @task
  end

  def create
    @task = Task.new(task_params)
    @task.user = current_user
    if @task.save
      render json: @task
    else
      render json: { message: "La tarea no se ejecuto" }
    end
  end

  def update
    @task = Task.find(params[:id])
    if @task.update(task_params)
      render json: @task, status: 200
    else
      render json: { message: "No se pudo actualizar"}
    end
  end

  def destroy
    @task = Task.destroy(params[:id])
    if @task.destroy
      render json: { message: "Se elimino correctamente" }
    else
      render json: { message: "No se pudo eliminar la tarea" }
    end
  end

  private

  def task_params
    params.require(:task).permit(:title, :task_date, :completed)
  end
end
