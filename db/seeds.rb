require "open-uri"
require "json"

url = "https://tmdb.lewagon.com/movie/top_rated"
movies = JSON.parse(URI.open(url).read)

movies["results"].each do |movie|
  film = Movie.find_or_initialize_by(title: movie["title"])

  film.update!(
    overview: movie["overview"],
    poster_url: "https://image.tmdb.org/t/p/w500#{movie['poster_path']}",
    backdrop_url: movie["backdrop_path"].present? ? "https://image.tmdb.org/t/p/original#{movie['backdrop_path']}" : nil,
    rating: movie["vote_average"]
  )
end

puts "#{Movie.count} movies available!"
