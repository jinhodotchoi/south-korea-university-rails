# frozen_string_literal: true

class UniversitiesController < ApplicationController
  def index
    @universities = University.ordered
    @universities = @universities.by_region(params[:region]) if params[:region].present?
    @universities = @universities.by_type(params[:type]) if params[:type].present?
    @universities = @universities.search(params[:q]) if params[:q].present?
    @universities = @universities.page(params[:page]).per(20)

    @regions = KOREA_REGIONS
  end

  def show
    @university = University.find(params[:id])
    @bookmarked = current_user&.bookmarked?(@university)
    @bookmark = current_user&.bookmarks&.find_by(university: @university)
    @related_posts = @university.posts.includes(:author).order(created_at: :desc).limit(5)
  end
end
