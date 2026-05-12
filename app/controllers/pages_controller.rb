class PagesController < ApplicationController
  before_action :require_user

  def home
    following_ids = current_user.following.pluck(:id) + [current_user.id]
    @tweets = Tweet.where(user_id: following_ids).includes(:user).order(created_at: :desc)


  end
end
