# frozen_string_literal: true

class PostsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_post!, only: [:edit, :update, :destroy]

  def index
    @posts = Post.includes(:author, :university)
    @posts = @posts.by_university(params[:university]) if params[:university].present?
    @posts = params[:sort] == "popular" ? @posts.popular : @posts.recent
    @posts = @posts.page(params[:page]).per(20)

    @universities = University.ordered

    respond_to do |format|
      format.html
      format.turbo_stream if params[:page].present?
    end
  end

  def show
    @comments = @post.comments.chronological.includes(:author)
    @comment = Comment.new
  end

  def new
    @post = current_user.posts.build
    @universities = University.ordered
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      attach_files if params[:post][:files].present?
      redirect_to @post, notice: "게시글이 작성되었습니다."
    else
      @universities = University.ordered
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @universities = University.ordered
  end

  def update
    if @post.update(post_params)
      attach_files if params[:post][:files].present?
      redirect_to @post, notice: "게시글이 수정되었습니다."
    else
      @universities = University.ordered
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @post.destroy
    redirect_to posts_path, notice: "게시글이 삭제되었습니다."
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :content, :university_id)
  end

  def authorize_post!
    redirect_to @post, alert: "권한이 없습니다." unless @post.owned_by?(current_user)
  end

  def attach_files
    params[:post][:files].reject(&:blank?).each do |file|
      @post.files.attach(file)
    end
  end
end
