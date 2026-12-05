# app/models/slack_profile.rb  (or app/services/)
class SlackProfile
  def self.fetch(slack_id)
    profile = client.users_profile_get(user: slack_id).profile

    {
      display_name: profile.display_name.presence || profile.real_name,
      profile_picture: profile.image_original
    }
  rescue Slack::Web::Api::Errors::SlackError => e
      Rails.logger.warn "SlackProfile fetch failed for #{slack_id}: #{e.message}"
      {}
  end

  def self.client
    Slack::Web::Client.new(token: ENV.fetch("SLACK_USER_TOKEN"))
  end
end
