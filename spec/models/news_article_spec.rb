require 'rails_helper'

RSpec.describe NewsArticle, type: :model do
  let(:valid_attributes) {
    {
      title: "Test Article",
      body: "<p>This is a test article body with some content.</p>",
      publication_date: Date.today,
      category: "Technology",
      author: "John Doe",
      like_counts_data: "2024-01-01:10|2024-01-02:15|2024-01-03:20"
    }
  }

  describe 'validations' do
    it 'is valid with valid attributes' do
      article = NewsArticle.new(valid_attributes)
      expect(article).to be_valid
    end

    it 'requires a title' do
      article = NewsArticle.new(valid_attributes.except(:title))
      expect(article).not_to be_valid
      expect(article.errors[:title]).to include("can't be blank")
    end

    it 'requires a unique title' do
      NewsArticle.create!(valid_attributes)
      duplicate = NewsArticle.new(valid_attributes)
      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:title]).to include("has already been taken")
    end

    it 'requires a body' do
      article = NewsArticle.new(valid_attributes.except(:body))
      expect(article).not_to be_valid
    end

    it 'requires an author' do
      article = NewsArticle.new(valid_attributes.except(:author))
      expect(article).not_to be_valid
    end

    it 'requires a publication_date' do
      article = NewsArticle.new(valid_attributes.except(:publication_date))
      expect(article).not_to be_valid
    end

    it 'requires a category' do
      article = NewsArticle.new(valid_attributes.except(:category))
      expect(article).not_to be_valid
    end
  end

  describe '#body_excerpt' do
    it 'returns full body if under 200 characters' do
      article = NewsArticle.new(body: "Short content")
      expect(article.body_excerpt).to eq("Short content")
    end

    it 'truncates body to 200 characters with ellipsis' do
      long_body = "a" * 250
      article = NewsArticle.new(body: long_body)
      expect(article.body_excerpt).to eq("a" * 200 + "...")
    end
  end

  describe '#calculate_total_likes' do
    it 'calculates total from like_counts_data' do
      article = NewsArticle.new(valid_attributes)
      expect(article.calculate_total_likes).to eq(45)
    end

    it 'returns 0 for blank like_counts_data' do
      article = NewsArticle.new(like_counts_data: nil)
      expect(article.calculate_total_likes).to eq(0)
    end
  end

  describe 'scopes' do
    before do
      NewsArticle.create!(valid_attributes)
      NewsArticle.create!(valid_attributes.merge(
        title: "Another Article",
        category: "Sports",
        author: "Jane Smith"
      ))
    end

    it 'filters by category' do
      results = NewsArticle.by_category("Technology")
      expect(results.count).to eq(1)
      expect(results.first.category).to eq("Technology")
    end

    it 'filters by author' do
      results = NewsArticle.by_author("Jane Smith")
      expect(results.count).to eq(1)
      expect(results.first.author).to eq("Jane Smith")
    end
  end
end

