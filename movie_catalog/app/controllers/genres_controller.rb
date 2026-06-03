class GenresController < ApplicationController
  before_action :set_genre, only: %i[show edit update destroy]

  # GET /genres
  def index
    @genres = Genre.all
  end

  # GET /genres/1
  def show
  end

  # GET /genres/new
  def new
    @genre = Genre.new
  end

  # GET /genres/1/edit
  def edit
  end

  # POST /genres
  def create
    @genre = Genre.new(genre_params)

    respond_to do |format|
      if @genre.save
        format.html do
          redirect_to @genre, notice: "Genre was successfully created."
        end

        format.json do
          render :show, status: :created, location: @genre
        end
      else
        format.html do
          render :new, status: :unprocessable_entity
        end

        format.json do
          render json: @genre.errors, status: :unprocessable_entity
        end
      end
    end
  end

  # PATCH/PUT /genres/1
  def update
    respond_to do |format|
      if @genre.update(genre_params)
        format.html do
          redirect_to @genre,
                      notice: "Genre was successfully updated."
        end

        format.json do
          render :show, status: :ok, location: @genre
        end
      else
        format.html do
          render :edit, status: :unprocessable_entity
        end

        format.json do
          render json: @genre.errors, status: :unprocessable_entity
        end
      end
    end
  end

  # DELETE /genres/1
  def destroy
    @genre.destroy

    respond_to do |format|
      format.html do
        redirect_to genres_path,
                    notice: "Genre was successfully destroyed."
      end

      format.json { head :no_content }
    end
  end

  private

  # Set genre
  def set_genre
    @genre = Genre.find(params[:id])
  end

  # Strong params
  def genre_params
    params.require(:genre).permit(:name)
  end
end