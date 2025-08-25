class FetchFeedService
  def initialize(feed); @feed = feed; end
  def call
    total_new = 0
    @feed.sources.find_each do |source|
      begin
        body = HTTPX.get(source.url).raise_for_status.to_s
        parsed = Feedjira.parse(body)
        parsed.entries.each do |entry|
          guid = entry.entry_id || entry.url || [entry.title, entry.published].compact.join("--")
          next if FeedItem.exists?(guid: guid)
          @feed.feed_items.create!(
            title: entry.title.to_s.strip,
            url: entry.url || entry.entry_id,
            content: (entry.respond_to?(:content) ? entry.content : entry.summary).to_s,
            published_at: entry.published || Time.current,
            guid: guid
          )
          total_new += 1
        end
      rescue => e
        Rails.logger.error("[FetchFeedService] Error con #{source.url}: #{e.class} - #{e.message}")
      end
    end
    total_new
  end
end
