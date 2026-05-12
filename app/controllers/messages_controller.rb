class MessagesController < ApplicationController
  before_action :require_user

  def index
    user_ids = Message.where("sender_id = ? OR recipient_id = ?", current_user.id, current_user.id)
                      .pluck(:sender_id, :recipient_id).flatten.uniq
    user_ids.delete(current_user.id)
    @chats = User.where(id: user_ids)
  end

  def show
    @recipient = User.find(params[:user_id])
    @messages = Message.where(
      "(sender_id = ? AND recipient_id = ?) OR (sender_id = ? AND recipient_id = ?)",
      current_user.id, @recipient.id, @recipient.id, current_user.id
    ).order(created_at: :asc)
    @message = Message.new
  end

  def create
    @message = current_user.sent_messages.build(message_params)
    if @message.save
      redirect_to chat_path(@message.recipient_id)
    else
      redirect_back fallback_location: root_path, alert: "Не вдалося надіслати."
    end
  end

  private

  def message_params
    params.require(:message).permit(:body, :recipient_id)
  end
end
