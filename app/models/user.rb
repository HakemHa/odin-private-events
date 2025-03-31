class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :created_events, foreign_key: "author_id", class_name: "Event"
  has_many :attendances, foreign_key: :event_attendee_id
  has_many :events_attented, through: :attendances, source: :event_attended
end
