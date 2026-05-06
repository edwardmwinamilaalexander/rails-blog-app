class CommentsController < ApplicationController
  before_action :authenticate_user!
  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      redirect_to @post ,notice: "Comment was successfully added."
    else
      redirect_to @post, alert: "Comment could not be saved"
    end
  end

  def destroy
    @post = Post.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
    authorize @comment
    @comment.destroy

    redirect_to @post, notice: "Comment deleted."
  end


  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
