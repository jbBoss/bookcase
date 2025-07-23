class BooksController < ApplicationController
  before_action :set_book, only: %i[show edit update destroy]

  # GET /books
  def index
    @books = Book.all

    # Filter by publisher
    if params[:publisher_id].present?
      @books = @books.where(publisher_id: params[:publisher_id])
    end

    # Search by title
    if params[:search].present?
      @books = @books.where("title LIKE ?", "%#{params[:search]}%")
    end

    # Pagination (Kaminari)
    @books = @books.page(params[:page]).per(10)
  end

  # GET /books/1
  def show
  end

  # GET /books/new
  def new
    @book = Book.new
  end

  # GET /books/1/edit
  def edit
  end

  # POST /books
  def create
    @book = Book.new(book_params)

    respond_to do |format|
      if @book.save
        format.html { redirect_to @book, notice: "Book was successfully created." }
        format.json { render :show, status: :created, location: @book }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /books/1
  def update
    respond_to do |format|
      if @book.update(book_params)
        format.html { redirect_to @book, notice: "Book was successfully updated." }
        format.json { render :show, status: :ok, location: @book }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /books/1
  def destroy
    @book.destroy!
    respond_to do |format|
      format.html { redirect_to books_path, notice: "Book was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    # Find a single book
    def set_book
      @book = Book.find(params[:id])
    end

    # Permit parameters from form
    def book_params
      params.require(:book).permit(:title, :genre, :year, :author_id, :publisher_id)
    end
end
