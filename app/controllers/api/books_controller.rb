# app/controllers/api/books_controller.rb
module Api
  class BooksController < ApplicationController
    def index
      books = Book.select(:id, :title, :author)
      render json: books
    end
  end
end
