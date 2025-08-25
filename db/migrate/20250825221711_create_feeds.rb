class CreateFeeds < ActiveRecord::Migration[8.0]
  def change
    create_table :feeds do |t|
      t.string :name
      t.text :description
      t.string :slug

      t.timestamps
    end
    add_index :feeds, :slug, unique: true
  end
end
