# frozen_string_literal: true

module My
  class BookmarksController < BaseController
    def index
      @bookmarks = current_user.bookmarks.includes(:university).recent.page(params[:page]).per(20)
    end

    def destroy
      @bookmark = current_user.bookmarks.find(params[:id])
      @bookmark.destroy

      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.remove("bookmark_#{@bookmark.id}") }
        format.html { redirect_to my_bookmarks_path, notice: "북마크가 해제되었습니다." }
      end
    end
  end
end
