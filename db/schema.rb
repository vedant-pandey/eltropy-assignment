# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_08_17_120214) do
  create_table "news_articles", force: :cascade do |t|
    t.string "title", null: false
    t.text "body", null: false
    t.date "publication_date", null: false
    t.string "category", null: false
    t.string "author", null: false
    t.text "like_counts_data"
    t.integer "total_likes", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author"], name: "index_news_articles_on_author"
    t.index ["category"], name: "index_news_articles_on_category"
    t.index ["publication_date"], name: "index_news_articles_on_publication_date"
    t.index ["title"], name: "index_news_articles_on_title", unique: true
  end
end
