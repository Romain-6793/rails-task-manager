class TasksController < ApplicationController
  before_action :set_task, only: [:show, :edit, :update, :destroy, :toggle]
  def index
    @tasks = Task.all
  end

  def show
  end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    @task.save # Will raise ActiveModel::ForbiddenAttributesError
    redirect_to task_path(@task)
  end

  def edit
  end

  def update
    @task.update(task_params)
    respond_to do |format|
    redirect_to list_path
    end
  end

  def destroy
    @task.destroy
    redirect_to list_path, status: :see_other
  end

  def toggle
    @task.update(completed: !@task.completed)
    redirect_to list_path
  end

  private

  def task_params
    params.require(:task).permit(:title, :details, :completed)
  end

  def set_task
    @task = Task.find(params[:id])
  end

end
