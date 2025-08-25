class FeedItem < ApplicationRecord
  belongs_to :feed

belongs_to :feed
validates :title, :url, presence: true
validates :guid, uniqueness: true, allow_nil: true
default_scope { order(published_at: :desc) }
end
