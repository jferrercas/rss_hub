class SourcesController < ApplicationController
  before_action :set_feed
  before_action :set_source, only: [:edit, :update, :destroy]

  def new
    @source = @feed.sources.new
  end

  def create
    @source = @feed.sources.new(source_params)
    if @source.save
      redirect_to @feed, notice: "Fuente añadida."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @source.update(source_params)
      redirect_to @feed, notice: "Fuente actualizada."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @source.destroy
    redirect_to @feed, notice: "Fuente eliminada."
  end

  private
  def set_feed
    @feed = Feed.friendly.find(params[:feed_id])
  rescue ActiveRecord::RecordNotFound
    @feed = Feed.find(params[:feed_id])
  end
  def set_source; @source = @feed.sources.find(params[:id]); end
  def source_params; params.require(:source).permit(:url, :kind); end
end
