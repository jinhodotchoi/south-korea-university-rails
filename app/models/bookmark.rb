# frozen_string_literal: true

class Bookmark < ApplicationRecord
  belongs_to :user
  belongs_to :university

  validates :user_id, uniqueness: { scope: :university_id, message: "이미 북마크한 대학입니다" }

  scope :recent, -> { order(created_at: :desc) }
end
