class Admin::DashboardController < Admin::BaseController
  def index
    @posts_count     = Post.count
    @comments_count  = Comment.count
    @users_count     = User.count
    @latest_posts    = Post.order(created_at: :desc).limit(5)
    @latest_comments = Comment.order(created_at: :desc).limit(5)
  end
end
