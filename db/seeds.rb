# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

%w[Backlog In-Progress Done].each_with_index do |name, index|
  board = Board.create!(name: name, position: index)

  3.times do |i|
    board.cards.create!(
      title: "#{name} Task #{i + 1}",
      body: "Description for #{name.downcase} task #{i + 1}",
      position: i + 1
    )
  end
end
