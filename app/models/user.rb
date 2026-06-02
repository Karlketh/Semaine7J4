class User < ApplicationRecord
  # Événements administrés (créés) par cet utilisateur
  has_many :administrated_events,
           class_name: "Event",
           foreign_key: "admin_id",
           dependent: :destroy

  # Participations de cet utilisateur à des événements
  has_many :attendances, dependent: :destroy
  has_many :participated_events, through: :attendances, source: :event

  validates :first_name, presence: true
  validates :last_name,  presence: true
  validates :email,      presence: true, uniqueness: true

  after_create :send_welcome_email

  private

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_now
  end
end
