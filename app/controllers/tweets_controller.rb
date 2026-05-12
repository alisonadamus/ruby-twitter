class TweetsController < ApplicationController
  before_action :require_user

  def new
    @tweet = Tweet.new
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)

    if @tweet.save
      path = @tweet.parent_id ? tweet_path(@tweet.parent_id) : root_path
      redirect_to path, notice: "Опубліковано!"
    else
      redirect_back fallback_location: root_path, alert: "Не вдалося опублікувати: " + @tweet.errors.full_messages.join(", ")
    end
  end

  def show
    @tweet = Tweet.find(params[:id])
    @replies = @tweet.replies.includes(:user).order(created_at: :asc)
    @reply = Tweet.new
  end

  private

  def tweet_params
    params.require(:tweet).permit(:content, :parent_id)
  end
end
