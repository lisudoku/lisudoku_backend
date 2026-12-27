require 'rails_helper'

describe 'PuzzleCollections', type: :request do
  let(:user) { create(:user) }
  let(:admin_user) { create(:user, admin: true) }
  let(:puzzle) { create(:puzzle) }
  let(:puzzle_collection) { create(:puzzle_collection) }

  describe 'show' do
    it 'sorts puzzles by difficulty, then by variant and id' do
      hard = create(:puzzle, difficulty: :hard9x9, public_id: nil)
      medium = create(:puzzle, difficulty: :medium9x9, public_id: nil)
      easy = create(:puzzle, difficulty: :easy9x9, public_id: nil)
      arrow = create(:puzzle, difficulty: :easy9x9, variant: :arrow, public_id: nil)
      another_easy = create(:puzzle, difficulty: :easy9x9, public_id: nil)
      puzzle_collection.puzzles << [hard, medium, another_easy, easy, arrow]

      get_api "/api/puzzle_collections/#{puzzle_collection.id}"

      expect(response).to have_http_status(200)
      puzzles = JSON.parse(response.body)['puzzles']
      expect(puzzles.pluck('id')).to eq [arrow.id, easy.id, another_easy.id, medium.id, hard.id]
    end
  end

  describe 'destroy' do
    it 'returns a permission error if normal user', :error_response do
      delete_api "/api/puzzle_collections/#{puzzle_collection.id}", {}, user

      expect(response).to have_http_status(403)
    end

    it 'deletes the puzzle collection if admin user' do
      puzzle.update!(source_collection_id: puzzle_collection.id)
      expect(puzzle.puzzle_collections_puzzles.count).to eq 1

      delete_api "/api/puzzle_collections/#{puzzle_collection.id}", {}, admin_user

      puzzle.reload
      expect(PuzzleCollection.count).to eq 0
      expect(puzzle.puzzle_collections_puzzles.count).to eq 0
      expect(puzzle.source_collection_id).to be_nil
    end
  end
end
