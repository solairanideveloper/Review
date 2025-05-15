class Review < ApplicationRecord
  belongs_to :user
  belongs_to :book

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :comment, presence: true

  def self.ransackable_attributes(auth_object = nil)
    %w[id rating comment created_at updated_at user_id book_id]
  end

  def self.ransackable_associations(auth_object = nil)
    %w[user book]
  end
end

