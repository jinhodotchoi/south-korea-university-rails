# frozen_string_literal: true

class PagesController < ApplicationController
  def home
    @university_counts = University.group(:region).count
    @total_universities = University.count
  end

  def about
  end

  def terms
  end

  def privacy
  end

  def contact
  end
end
