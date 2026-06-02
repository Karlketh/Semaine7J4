class Attendance < ApplicationRecord
  belongs_to :user
  belongs_to :event

  validates :stripe_customer_id, presence: true
  validates :user_id, uniqueness: { scope: :event_id, message: "participe déjà à cet événement" }

  after_create :notify_event_admin

  private

  def notify_event_admin
    AttendanceMailer.new_attendance_email(self).deliver_now
  end
end
