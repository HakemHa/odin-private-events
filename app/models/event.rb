class Event < ApplicationRecord
  belongs_to :author, class_name: "User"
  has_many :attendances, foreign_key: :event_attended_id
  has_many :attendees, through: :attendances, source: :event_attendee

  scope :past, -> { where("date <= ?", DateTime.now) }
  scope :upcoming, -> { where("date > ?", DateTime.now) }
end
