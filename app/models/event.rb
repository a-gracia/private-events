class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :event_attendances, foreign_key: :event_id, dependent: :destroy
  has_many :attendees, through: :event_attendances

  scope :past, -> { where("event_date < :today", { today: Time.now }) }
  scope :upcoming, -> { where("event_date >= :today", { today: Time.now }) }

  enum :visibility, { invite_only: 0, public_event: 1 }
end
