class Book < ApplicationRecord
  # Associations
  has_many :reviews, dependent: :destroy          # When a book is deleted, its reviews are also deleted
  has_many :reviewers, through: :reviews, source: :user 
  has_many :favorites, dependent: :destroy
  has_many :favorited_by_users, through: :favorites, source: :user # A book has many reviewers (users who reviewed it)

  # Optional Ransack configuration for search/filtering
  def self.ransackable_associations(auth_object = nil)
    ["reviews"]
  end

  def self.ransackable_attributes(auth_object = nil)
    column_names
  end
end
