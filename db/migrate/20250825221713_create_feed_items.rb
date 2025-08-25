class CreateFeedItems < ActiveRecord::Migration[8.0]
  def change
    create_table :feed_items do |t|
      t.references :feed, null: false, foreign_key: true
      t.string :title
      t.string :url
      t.datetime :published_at
      t.text :content
      t.string :guid

      t.timestamps
    end
    add_index :feed_items, :guid
  end
end
