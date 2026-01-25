# frozen_string_literal: true

class MapController < ApplicationController
  def show
    @university_counts = University.group(:region).count
    @regions = KOREA_REGIONS.map do |r|
      r.merge(count: @university_counts[r[:name]] || 0)
    end
  end

  def region
    @region_code = params[:code]
    region_data = KOREA_REGIONS.find { |r| r[:code] == @region_code }
    @region_name = region_data&.dig(:name)
    @universities = University.by_region(@region_name).ordered
  end
end
