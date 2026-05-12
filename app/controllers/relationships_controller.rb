class RelationshipsController < ApplicationController
  before_action :require_user

  def create
    user = User.find(params[:followed_id])
    current_user.follow(user)
    redirect_back fallback_location: users_path, notice: "Ви підписалися на #{user.name}"
  end

  def destroy
    relationship = Relationship.find(params[:id])
    user = relationship.followed
    relationship.destroy
    redirect_back fallback_location: users_path, notice: "Ви відписалися від #{user.name}"
  end
end
