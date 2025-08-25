Rails.application.routes.draw do
  root "feeds#index"
  resources :feeds do
    resources :sources, except: [:show]
    resources :feed_items, only: [:index]
    post :refresh, on: :member
  end
  get "/f/:id", to: "public_feeds#show", as: :public_feed, defaults: { format: :rss }
end

