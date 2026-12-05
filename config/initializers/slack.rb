Slack.configure do |config|
  config.token = ENV.fetch("SLACK_USER_TOKEN")
end
