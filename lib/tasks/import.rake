namespace :import do
  desc "Import news articles from CSV and HTML files in /data directory"
  task news_articles: :environment do
    require "csv"

    data_dir = Rails.root.join("data")
    csv_file = data_dir.join("news_articles.csv")

    unless File.exist?(csv_file)
      puts "Error: #{csv_file} not found!"
      puts "Please unzip news_app_data.zip into the /data directory"
      exit
    end

    imported = 0
    updated = 0

    CSV.foreach(csv_file, headers: true, col_sep: ",", quote_char: '"') do |row|
      title = row["title"]

      # Generate HTML filename
      filename = title.downcase
                     .gsub(" ", "_")
                     .gsub("-", "_")
                     .gsub("/", "_")
                     .gsub(".", "")
                     .gsub(":", "")
                     .gsub("'", "")
                     .gsub("%", "")

      html_file = data_dir.join("#{filename}.html")

      unless File.exist?(html_file)
        puts "Warning: HTML file not found for '#{title}': #{html_file}"
        next
      end

      body_content = File.read(html_file)

      article = NewsArticle.find_or_initialize_by(title: title)

      is_new = article.new_record?

      article.assign_attributes(
        body: body_content,
        publication_date: row["publication_date"],
        category: row["category"],
        author: row["author"],
        like_counts_data: row["like_counts_per_date"]
      )

      if article.save
        is_new ? imported += 1 : updated += 1
        puts "#{is_new ? 'Imported' : 'Updated'}: #{title}"
      else
        puts "Error saving article '#{title}': #{article.errors.full_messages.join(', ')}"
      end
    end

    puts "\nImport complete!"
    puts "Articles imported: #{imported}"
    puts "Articles updated: #{updated}"
    puts "Total articles in database: #{NewsArticle.count}"
  end
end
