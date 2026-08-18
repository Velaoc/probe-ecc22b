# frozen_string_literal: true

# The one-page guestbook. The root action renders the form and the wall on
# the same page; create accepts a new entry and bounces back to the top of
# the wall. No accounts involved — anyone can read or post.
class MessagesController < ApplicationController
  def index
    @messages = Message.newest_first
    @message = Message.new
  end

  def create
    @message = Message.new(message_params)

    if @message.save
      redirect_to root_path, notice: "Thanks for signing the guestbook!"
    else
      @messages = Message.newest_first
      render :index, status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:display_name, :body)
  end
end
