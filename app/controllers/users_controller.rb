class UsersController < ApplicationController
  def show
    @created_events = User.find(params[:id]).created_events
    @joined_events = User.find(params[:id]).events_attented
  end
end
