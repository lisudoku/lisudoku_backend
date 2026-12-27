class PuzzleCollectionSerializer < ActiveModel::Serializer
  attributes :id, :name, :url
  has_many :puzzles, serializer: PuzzleSerializer

  def puzzles
    difficulty_order = Puzzle.difficulties.keys.each_with_index.to_h
    object.puzzles.sort_by { |puzzle| [difficulty_order.fetch(puzzle.difficulty), puzzle.variant, puzzle.id] }
  end
end
