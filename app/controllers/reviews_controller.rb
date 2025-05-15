class ReviewsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_book
  before_action :set_review, only: [:edit, :update, :destroy]
  before_action :authorize_review, only: [:edit, :update, :destroy]

  def create
    @review = @book.reviews.build(review_params)
    @review.user = current_user

    if @review.save
      ReviewMailer.thank_you_email(@review).deliver_now
      respond_to do |format|
        format.html { redirect_to @book, notice: 'Review was successfully created.' }
        format.js   # renders create.js.erb
      end
    else
      respond_to do |format|
        format.html { redirect_to @book, alert: 'Failed to submit review.' }
        format.js   # renders create.js.erb with error
      end
    end
  end

  def edit; end

  def update
    if @review.update(review_params)
      redirect_to book_path(@book), notice: 'Review updated successfully.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @review.user == current_user
      @review.destroy
      respond_to do |format|
        format.js   # renders destroy.js.erb
        format.html { redirect_to book_path(@book), notice: 'Review deleted.' }
      end
    else
      respond_to do |format|
        format.html { redirect_to book_path(@book), alert: 'Not authorized.' }
        format.js { render js: "alert('Not authorized.');" }
      end
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_review
    @review = @book.reviews.find(params[:id])
  end

  def authorize_review
    unless @review.user == current_user
      respond_to do |format|
        format.html { redirect_to book_path(@book), alert: 'Not authorized.' }
        format.js { render js: "alert('Not authorized.');" }
      end
    end
  end

  def review_params
    params.require(:review).permit(:rating, :comment)
  end
end
