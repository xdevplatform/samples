# This script uses your bearer token to authenticate and retrieve the specified User objects (by ID)

require 'json'
require 'typhoeus'

# The code below sets the bearer token from your environment variables
# To set environment variables on Mac OS X, run the export command below from the terminal:
# export BEARER_TOKEN='YOUR-TOKEN'
bearer_token = ENV["BEARER_TOKEN"]

user_lookup_url = "https://api.x.com/2/users"

# Specify the User IDs that you want to lookup below (to 100 per request)
user_ids = "2244994945,783214"

# Choose the extra fields returned for each user:
# https://docs.x.com/x-api/users/get-users-by-ids
params = {
  "ids": user_ids,
  "user.fields": "created_at,description,public_metrics",
  # To also return each user's pinned post, uncomment both lines:
  # "expansions": "pinned_tweet_id",
  # "tweet.fields": "created_at,text",
}

def user_lookup(url, bearer_token, params)
  options = {
    method: 'get',
    headers: {
      "User-Agent": "v2UserLookupRuby",
      "Authorization": "Bearer #{bearer_token}"
    },
    params: params
  }

  request = Typhoeus::Request.new(url, options)
  response = request.run

  return response
end

response = user_lookup(user_lookup_url, bearer_token, params)
puts response.code, JSON.pretty_generate(JSON.parse(response.body))
