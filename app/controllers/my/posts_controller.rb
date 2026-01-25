# frozen_string_literal: true

module My
  class PostsController < BaseController
    def index
      @posts = current_user.posts.includes(:university).recent.page(params[:page]).per(20)
    end
  end
end
