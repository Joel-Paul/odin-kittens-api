
class KittensController < ApplicationController
  before_action :set_kitten, only: [ :show, :edit, :update, :destroy ]

  def index
    @kittens = Kitten.all
    respond_to do |format|
      format.html
      format.json { render json: @kittens }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new kitten_params
    if @kitten.save
      flash[:notice] = "Kitten successfully created!"
      redirect_to @kitten
    else
      flash[:alert] = "Unable to create kitten"
      render :new, status: :unprocessable_entity
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: @kitten }
    end
  end

  def edit
  end

  def update
    if @kitten.update(kitten_params)
      flash[:notice] = "Kitten updated"
      redirect_to @kitten
    else
      flash[:alert] = "Unable to update kitten"
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten.destroy created!
    flash[:notice] = "Kitten deleted"
    redirect_to kittens_path
  end

  private

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end

  def set_kitten
    @kitten = Kitten.find params[:id]
  end
end
