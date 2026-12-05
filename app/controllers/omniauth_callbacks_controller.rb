class OmniauthCallbacksController < ApplicationController
  def create
    auth_hash = request.env["omniauth.auth"]
    slack_id = auth_hash.info.slack_id
    email = auth_hash.info.email
    profile = SlackProfile.fetch(slack_id)
    user = User.find_or_create_by(slack_id: slack_id, email: email)
    user.update(profile)
    reset_session
    session[:id] = user.id
    redirect_to root_path, notice: "Signed in successfully."
  end

  def failure
    redirect_to root_path, alert: "Authentication failed, please try again."
  end
end
