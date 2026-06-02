class Event < ApplicationRecord
  # L'utilisateur qui a créé l'événement
  belongs_to :admin, class_name: "User"

  # Participations à cet événement
  has_many :attendances, dependent: :destroy
  has_many :participants, through: :attendances, source: :user

  validates :start_date,
            presence: true

  validates :duration,
            presence: true,
            numericality: { only_integer: true, greater_than: 0 }

  validates :title,
            presence: true,
            length: { minimum: 5, maximum: 140 }

  validates :description,
            presence: true,
            length: { minimum: 20, maximum: 1000 }

  validates :price,
            presence: true,
            numericality: { only_integer: true,
                            greater_than_or_equal_to: 1,
                            less_than_or_equal_to: 1000 }

  validates :location, presence: true

  validate :start_date_cannot_be_in_the_past
  validate :duration_must_be_multiple_of_five

  private

  def start_date_cannot_be_in_the_past
    return if start_date.blank?
    errors.add(:start_date, "ne peut pas être dans le passé") if start_date < Time.current
  end

  def duration_must_be_multiple_of_five
    return if duration.blank?
    errors.add(:duration, "doit être un multiple de 5") unless (duration % 5).zero?
  end
end
