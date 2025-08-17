class CreateNewsArticles < ActiveRecord::Migration[8.0]
  def change
    create_table :news_articles do |t|
      t.string :title, null: false
      t.text :body, null: false
      t.date :publication_date, null: false
      t.string :category, null: false
      t.string :author, null: false
      t.text :like_counts_data
      t.integer :total_likes, default: 0

      t.timestamps
    end

    add_index :news_articles, :title, unique: true
    add_index :news_articles, :category
    add_index :news_articles, :author
    add_index :news_articles, :publication_date
  end
end
