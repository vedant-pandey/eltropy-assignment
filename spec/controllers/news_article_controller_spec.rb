require 'rails_helper'

RSpec.describe NewsArticlesController, type: :controller do
  let!(:article1) {
    NewsArticle.create!(
      title: "First Article",
      body: "First article body content",
      publication_date: Date.today,
      category: "Technology",
      author: "John Doe",
      like_counts_data: "2024-01-01:10"
    )
  }

  let!(:article2) {
    NewsArticle.create!(
      title: "Second Article",
      body: "Second article body content",
      publication_date: Date.today - 1,
      category: "Sports",
      author: "Jane Smith",
      like_counts_data: "2024-01-01:20"
    )
  }

  describe 'GET #index' do
    it 'returns all articles' do
      get :index
      expect(response).to be_successful
      expect(assigns(:news_articles).count).to eq(2)
    end

    it 'filters by category' do
      get :index, params: { category: "Technology" }
      expect(assigns(:news_articles).count).to eq(1)
      expect(assigns(:news_articles).first).to eq(article1)
    end

    it 'filters by author' do
      get :index, params: { author: "Jane Smith" }
      expect(assigns(:news_articles).count).to eq(1)
      expect(assigns(:news_articles).first).to eq(article2)
    end

    it 'combines category and author filters' do
      get :index, params: { category: "Technology", author: "John Doe" }
      expect(assigns(:news_articles).count).to eq(1)
    end

    it 'returns JSON format' do
      get :index, format: :json
      json = JSON.parse(response.body)
      expect(json.length).to eq(2)
      expect(json.first['title']).to eq("First Article")
    end
  end

  describe 'GET #show' do
    it 'returns the requested article' do
      get :show, params: { id: article1.id }
      expect(response).to be_successful
      expect(assigns(:news_article)).to eq(article1)
    end

    it 'returns JSON format' do
      get :show, params: { id: article1.id }, format: :json
      json = JSON.parse(response.body)
      expect(json['title']).to eq("First Article")
      expect(json['body']).to eq("First article body content")
    end
  end
end
