xml.instruct!
xml.rss version: "2.0" do
  xml.channel do
    xml.title @feed.name
    xml.description @feed.description
    xml.link root_url
    @feed.feed_items.limit(50).each do |item|
      xml.item do
        xml.title item.title
        xml.link item.url
        xml.pubDate item.published_at.to_s(:rfc822)
        xml.guid item.guid || item.url
        xml.description item.content.to_s.truncate(500)
      end
    end
  end
end
