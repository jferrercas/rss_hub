class FeedsController < ApplicationController
  before_action :set_feed, only: [:show, :edit, :update, :destroy, :refresh]

  def index
    @feeds = Feed.all
  end

  def show; end
  def new; @feed = Feed.new; end

  def create
    @feed = Feed.new(feed_params)
    if @feed.save
      redirect_to @feed, notice: "Feed creado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @feed.update(feed_params)
      redirect_to @feed, notice: "Feed actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @feed.destroy
    redirect_to feeds_path, notice: "Feed eliminado."
  end

  def refresh
    count = FetchFeedService.new(@feed).call
    redirect_to @feed, notice: "Importados #{count} elementos."
  end

  private
  def set_feed
    @feed = Feed.friendly.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    @feed = Feed.find(params[:id])
  end
  def feed_params
    params.require(:feed).permit(:name, :description)
  end
end
