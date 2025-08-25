class PublicFeedsController < ApplicationController
  def show
    @feed = Feed.friendly.find(params[:id])
    respond_to { |format| format.rss }
  end
end
