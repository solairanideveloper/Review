class BooksController < ApplicationController
  # Show all books with pagination and filtering
  def index
    @books = Book.all

    # Apply filters if present
    @books = @books.where("title LIKE ?", "%#{params[:title]}%") if params[:title].present?
    @books = @books.where("author LIKE ?", "%#{params[:author]}%") if params[:author].present?
    @books = @books.where(genre: params[:genre]) if params[:genre].present?

    # Apply pagination
    @books = @books.page(params[:page]).per(10)  
  end

  # Show individual book details and its reviews
  def show
    @book = Book.find_by(id: params[:id])

    if @book.nil?
      redirect_to books_path, alert: "Book not found."
      return
    end

    # Fetch and paginate book reviews (with user info for display)
    @reviews = @book.reviews.includes(:user).order(created_at: :desc).page(params[:page]).per(5)

    # Initialize review form object
    if user_signed_in?
      # Allow only one review per user per book (optional logic)
      @review = current_user.reviews.find_by(book_id: @book.id) || @book.reviews.build
    else
      @review = @book.reviews.build
    end
  end
end
