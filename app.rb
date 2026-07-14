# Ruby Sinatra banking app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-banking-123"

ITEMS = []

get "/bankings" do
  ITEMS.join("\n")
end

post "/bankings" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
