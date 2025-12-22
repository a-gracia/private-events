class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @past_events = Event.joins(:event_attendances).where(event_attendances: { attendee_id: @user.id }).where("event_date < :today", { today: Time.now }).distinct

    @future_events = Event.joins(:event_attendances).where(event_attendances: { attendee_id: @user.id }).where("event_date >= :today", { today: Time.now }).distinct
  end
end
