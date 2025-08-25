class FeedItemsController < ApplicationController
  before_action :set_feed
  def index
    @feed_items = @feed.feed_items.page(params[:page]).per(50)
  end
  private
  def set_feed
    @feed = Feed.friendly.find(params[:feed_id])
  rescue ActiveRecord::RecordNotFound
    @feed = Feed.find(params[:feed_id])
  end
end
