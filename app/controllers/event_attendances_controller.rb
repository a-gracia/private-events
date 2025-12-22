class EventAttendancesController < ApplicationController
  def create
    @attendee = current_user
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
end
