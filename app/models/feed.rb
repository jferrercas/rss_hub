class Feed < ApplicationRecord

extend FriendlyId
friendly_id :name, use: :slugged
has_many :sources, dependent: :destroy
has_many :feed_items, dependent: :destroy
validates :name, presence: true
def should_generate_new_friendly_id?
  slug.blank? || will_save_change_to_name?
end
end
