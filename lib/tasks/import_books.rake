namespace :import do
  desc "Import books from a CSV file"
  task books: :environment do
    require 'csv'

    file_path = Rails.root.join('lib', 'assets', 'books.csv')

    unless File.exist?(file_path)
      puts "CSV file not found at #{file_path}"
      next
    end

    puts "Importing books from #{file_path}..."

    CSV.foreach(file_path, headers: true) do |row|
      book = Book.find_or_initialize_by(title: row['title'], author: row['author'])
      book.genre = row['genre']
      book.description = row['description']
      if book.save
        puts " Imported: #{book.title}"
      else
        puts " Failed to import: #{row['title']} – #{book.errors.full_messages.join(', ')}"
      end
    end

    puts "📚 Book import complete."
  end
end
