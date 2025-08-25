class Source < ApplicationRecord
  belongs_to :feed

belongs_to :feed
validates :url, presence: true, format: URI::DEFAULT_PARSER.make_regexp(%w[http https])
end
