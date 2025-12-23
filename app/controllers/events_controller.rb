class EventsController < ApplicationController
  def index
  end

  def new
    @event = Event.new
  end

  def create
    @event = current_user.created_events.build(event_params)
    if @event.save
      redirect_to @event, notice: "Event created"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @event = Event.find(params[:id])
  end

  def destroy
    @event = Event.find(params[:id])

    if @event.destroy
      redirect_to user_path(current_user), notice: "Event deleted"
    else
      render @event, status: :unprocessable_entity
    end
  end

  def edit
    @event = Event.find(params[:id])
  end

  def update
    @event = Event.find(params[:id])
    @event.update(event_params)

    if @event.save
      redirect_to @event, notice: "Event updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def toggle_visibility
    @event = Event.find(params[:id])
    @event.invite_only? ? @event.public_event! : @event.invite_only!
    redirect_to @event, notice: "Visibility changed"
  end

  private
  def event_params
    params.expect(event: [ :name, :event_date ])
  end
end
