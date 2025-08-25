class CreateSources < ActiveRecord::Migration[8.0]
  def change
    create_table :sources do |t|
      t.references :feed, null: false, foreign_key: true
      t.string :url
      t.string :kind

      t.timestamps
    end
  end
end
