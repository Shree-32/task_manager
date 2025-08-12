class TasksController < ApplicationController
  before_action :set_task, only: [:edit, :update, :destroy]

  def index
    @tasks = Task.all
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    if @task.save
      respond_to do |format|
        format.turbo_stream
        format.html{redirect_to tasks_path }
      end
    else
      render :index
    end
  end

  def edit; end

  def update
    if @task.update(task_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to tasks_path }
      end
    else
      render :edit
    end
  end

  def destroy
  @task.destroy
  respond_to do |format|
    format.turbo_stream
    format.html { redirect_to tasks_path }
  end
end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title)
  end
end
