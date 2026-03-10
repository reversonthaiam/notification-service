class Notification < ApplicationRecord
  validates :event_type, presence: true, inclusion: { in: %w[task_created task_completed task_failed] }
  validates :task_id, presence: true
  validates :user_id, presence: true
  validates :user_email, presence: true
end