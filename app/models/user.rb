# frozen_string_literal: true

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :bookmarks, dependent: :destroy
  has_many :bookmarked_universities, through: :bookmarks, source: :university
  has_many :posts, foreign_key: :author_id, dependent: :destroy
  has_many :comments, foreign_key: :author_id, dependent: :destroy

  has_one_attached :avatar

  validates :name, presence: true, length: { maximum: 100 }

  def avatar_url_display
    if avatar.attached?
      Rails.application.routes.url_helpers.rails_blob_path(avatar, only_path: true)
    else
      image_url
    end
  end

  def bookmarked?(university)
    bookmarks.exists?(university: university)
  end
end
