# frozen_string_literal: true

class Post < ApplicationRecord
  belongs_to :author, class_name: "User"
  belongs_to :university, optional: true
  has_many :comments, dependent: :destroy

  has_many_attached :files

  validates :title, presence: true, length: { maximum: 200 }
  validates :content, presence: true

  scope :recent, -> { order(created_at: :desc) }
  scope :popular, -> { left_joins(:comments).group(:id).order("COUNT(comments.id) DESC") }
  scope :by_university, ->(id) { where(university_id: id) if id.present? }

  def comment_count
    comments.count
  end

  def owned_by?(user)
    author_id == user&.id
  end
end
