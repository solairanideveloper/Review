# === app/controllers/favorites_controller.rb ===
class FavoritesController < ApplicationController
  before_action :authenticate_user!

  def create
    current_user.favorites.create(book_id: params[:book_id])
    redirect_to book_path(params[:book_id]), notice: 'Book favorited.'
  end

  def destroy
    current_user.favorites.find_by(book_id: params[:book_id])&.destroy
    redirect_to book_path(params[:book_id]), notice: 'Book unfavorited.'
  end
end
