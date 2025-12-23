class EventAttendancesController < ApplicationController
  def create
    @attendee = User.find_by(email: params[:email]) ? User.find_by(email: params[:email]) : current_user
    @event = Event.find(params[:event_id])

    @event_attendance = EventAttendance.new
    @event_attendance.attendee = @attendee
    @event_attendance.event = @event

    if @event_attendance.save
      redirect_to @event, notice: "Attending event"
    else
      render @event, status: :unprocessable_entity
    end
  end

  def destroy
    @event = Event.find(params[:id])
    @event_attendance = current_user.event_attendances.find_by(event_id: params[:id])

    if @event_attendance.destroy
      redirect_to @event, notice: "Not attending event"
    else
      render @event, status: :unprocessable_entity
    end
  end
end
