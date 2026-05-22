class PostsController < ApplicationController
  before_action :require_login, only: [:new, :create]

  def new
    @post = Post.new
  end

  def create
    @post = Post.new(post_params)
    @post.user_id = current_user.id
    @post.likes = 0
    if @post.save
      redirect_to posts_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    @users = User.all
    @posts = Post.all
  end

  private
    def require_login
      return true if user_signed_in?
      redirect_to new_session_path
    end

    def post_params
      params.expect(post: [:body])
    end
end
