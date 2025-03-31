class EventsController < ApplicationController
  before_action :authenticate_user!, only: [ :new, :create ]
  def index
    @events = Event.all
  end

  def new
    @new_event = Event.new
  end

  def create
    @author = User.find(current_user.id)
    @new_event = @author.created_events.build(event_params)
    if @new_event.save
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def event_params
    params.expect(event: [ :name, :date, :location ])
  end
end
