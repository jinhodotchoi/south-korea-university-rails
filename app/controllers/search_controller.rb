# frozen_string_literal: true

class SearchController < ApplicationController
  def index
    @query = params[:q]
    @universities = University.search(@query).ordered.limit(50) if @query.present?
    @universities ||= University.none

    respond_to do |format|
      format.html
      format.turbo_stream
    end
  end
end
