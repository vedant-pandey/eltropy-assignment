class NewsArticle < ApplicationRecord
  validates :title, presence: true, uniqueness: true
  validates :body, presence: true
  validates :author, presence: true
  validates :publication_date, presence: true
  validates :category, presence: true

  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :by_author, ->(author) { where(author: author) if author.present? }

  def body_excerpt(max_chars = 200)
    return body if body.length <= max_chars
    body[0...max_chars] + "..."
  end

  def like_counts
    return {} if like_counts_data.blank?
    like_counts_data.split("|").each_with_object({}) do |pair, hash|
      date, count = pair.split(":")
      hash[date] = count.to_i
    end
  end

  def calculate_total_likes
    like_counts.values.sum
  end

  # Update total_likes before saving
  before_save :set_total_likes

  private

  def set_total_likes
    self.total_likes = calculate_total_likes
  end
end
