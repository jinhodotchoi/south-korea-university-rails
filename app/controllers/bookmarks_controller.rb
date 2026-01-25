# frozen_string_literal: true

class BookmarksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_university

  def create
    @bookmark = current_user.bookmarks.build(university: @university)

    respond_to do |format|
      if @bookmark.save
        format.turbo_stream
        format.html { redirect_to @university, notice: "북마크에 추가되었습니다." }
      else
        format.html { redirect_to @university, alert: "북마크 추가에 실패했습니다." }
      end
    end
  end

  def destroy
    @bookmark = current_user.bookmarks.find_by(university: @university)
    @bookmark&.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to @university, notice: "북마크가 해제되었습니다." }
    end
  end

  private

  def set_university
    @university = University.find(params[:university_id] || params[:id])
  end
end
