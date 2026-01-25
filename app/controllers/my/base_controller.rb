# frozen_string_literal: true

module My
  class BaseController < ApplicationController
    before_action :authenticate_user!
  end
end
