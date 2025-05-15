class User < ApplicationRecord
  # Devise Modules for user authentication
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  
  # Validations
  validates :terms_and_conditions, acceptance: true, on: :create  # User must accept terms on account creation

  # Associations
  has_many :reviews, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_books, through: :favorites, source: :book
    # A user can have many reviews; if the user is deleted, their reviews are also deleted

  # Ransackable Attributes (for searching/filtering)
  def self.ransackable_attributes(auth_object = nil)
    %w[id name email bio admin created_at updated_at]  # Specify which attributes can be used for searching
  end

  # Ransackable Associations (for searching/filtering by related models)
  def self.ransackable_associations(auth_object = nil)
    %w[reviews]  # You can filter/search by reviews associated with the user
  end
end
