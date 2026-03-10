class NotificationsController < ApplicationController
  def index
    notifications = Notification.order(created_at: :desc)
    render json: notifications, status: :ok
  end

  def create
    notification = Notification.new(notification_params)

    if notification.save
      render json: { message: "Notificacao criada com sucesso", notification: notification }, status: :created
    else
      render json: { errors: notification.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def notification_params
    params.permit(:event_type, :task_id, :user_id, :user_email, payload: {})
  end
end