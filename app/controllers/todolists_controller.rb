class TodolistsController < ApplicationController
  def index
    @todolists = Todolist.all
    @todolist = Todolist.new
  end

  def show
    @todolist = Todolist.find(params[:id])
  end

  def create
    @todolist = Todolist.new(todolist_params)
    if @todolist.save
      redirect_to todolists_path
    else
      @todolists = Todolist.all
      render :index
    end
  end


  def destroy
    @todolist = Todolist.find(params[:id])
    @todolist.destroy
    redirect_to todolists_path
  end

  private

  def todolist_params
    params.require(:todolist).permit(:title)
  end
end
