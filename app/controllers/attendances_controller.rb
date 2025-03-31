class AttendancesController < ApplicationController
  def new
    @new_attendance = Attendance.new
    @event_attendees = Event.find(params[:id]).attendees
    @create_link = "/events/create/" + params[:id]
    @destroy_link = "/events/destroy/" + params[:id]
  end

  def create
    @event_link = "/events/new/" + params[:id]
    @new_attendance = Attendance.new(
      event_attendee_id: current_user.id,
      event_attended_id: params[:id]
    )
    if @new_attendance.save
      redirect_to @event_link
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @event_link = "/events/new/" + params[:id]
    if Attendance.find_by(event_attendee_id: current_user.id).destroy
      redirect_to @event_link
    else
      render :new, status: :unprocessable_entity
    end
  end
end
