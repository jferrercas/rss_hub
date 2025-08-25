# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
tech = Feed.find_or_create_by!(name: "Tech Mix", description: "Agregador de tecnología")
tech.sources.find_or_create_by!(url: "https://hnrss.org/frontpage")
tech.sources.find_or_create_by!(url: "https://techcrunch.com/feed/")

noticias = Feed.find_or_create_by!(name: "Noticias ES+EN", description: "Medios generalistas")
noticias.sources.find_or_create_by!(url: "https://elpais.com/rss/elpais/portada.xml")
noticias.sources.find_or_create_by!(url: "http://feeds.bbci.co.uk/news/rss.xml")

economia = Feed.find_or_create_by!(name: "Economía", description: "Finanzas y economía")
economia.sources.find_or_create_by!(url: "https://www.eleconomista.es/rss/rss-economia.php")
