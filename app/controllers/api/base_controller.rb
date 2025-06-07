class Api::BaseController < ApplicationController
  protect_from_forgery with: :null_session

  use OpenapiFirst::Middlewares::RequestValidation,
    spec: Rails.root.join("docs", "openapi.yaml"),
    error_response: :jsonapi,
    raise_error: false
end
