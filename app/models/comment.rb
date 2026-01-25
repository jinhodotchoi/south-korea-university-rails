# frozen_string_literal: true

class Comment < ApplicationRecord
  belongs_to :author, class_name: "User"
  belongs_to :post

  validates :content, presence: true

  scope :chronological, -> { order(created_at: :asc) }

  def owned_by?(user)
    author_id == user&.id
  end
end
