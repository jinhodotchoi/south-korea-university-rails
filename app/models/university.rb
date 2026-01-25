# frozen_string_literal: true

class University < ApplicationRecord
  has_many :bookmarks, dependent: :destroy
  has_many :bookmarking_users, through: :bookmarks, source: :user
  has_many :posts, dependent: :nullify

  has_one_attached :image

  validates :name, presence: true
  validates :region, presence: true
  validates :address, presence: true
  validates :university_type, presence: true

  scope :by_region, ->(region) { where(region: region) if region.present? }
  scope :by_type, ->(type) { where(university_type: type) if type.present? }
  scope :search, ->(query) {
    where("name LIKE :q OR name_en LIKE :q", q: "%#{query}%") if query.present?
  }
  scope :ordered, -> { order(name: :asc) }

  def self.region_code_for(name)
    REGION_NAMES[name]
  end

  def self.region_name_for(code)
    REGION_CODES[code]
  end

  def bookmark_count
    bookmarks.count
  end

  def region_code
    REGION_NAMES[region]
  end
end
