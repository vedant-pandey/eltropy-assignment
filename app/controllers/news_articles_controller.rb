class NewsArticlesController < ApplicationController
  before_action :set_news_article, only: [ :show ]

  def index
    @news_articles = NewsArticle.all
    @news_articles = @news_articles.by_category(params[:category])
    @news_articles = @news_articles.by_author(params[:author])

    # Pagination (10 articles per page)
    @news_articles = @news_articles.page(params[:page]).per(10)

    # Get unique categories and authors for filter dropdowns
    @categories = NewsArticle.distinct.pluck(:category).sort
    @authors = NewsArticle.distinct.pluck(:author).sort

    respond_to do |format|
      format.html
      format.json { render json: articles_json(@news_articles) }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render json: article_json(@news_article) }
    end
  end

  private

  def set_news_article
    @news_article = NewsArticle.find(params[:id])
  end

  def articles_json(articles)
    articles.map { |article| article_json(article) }
  end

  def article_json(article)
    {
      id: article.id,
      title: article.title,
      publication_date: article.publication_date,
      author: article.author,
      category: article.category,
      total_likes: article.total_likes,
      body: article.body
    }
  end
end
