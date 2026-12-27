require 'rails_helper'

describe 'PuzzleCollections', type: :request do
  let(:user) { create(:user) }
  let(:admin_user) { create(:user, admin: true) }
  let(:puzzle) { create(:puzzle) }
  let(:puzzle_collection) { create(:puzzle_collection) }

  describe 'index' do
    before do
      allow(Rails).to receive(:cache).and_return(ActiveSupport::Cache::MemoryStore.new)
    end

    def collections
      get_api '/api/puzzle_collections', admin_user
      JSON.parse(response.body).fetch('puzzle_collections')
    end

    it 'reuses the serialized list when nothing changes' do
      puzzle_collection
      expect(PuzzleCollectionSerializer).to receive(:new).once.and_call_original

      2.times { expect(collections.first['id']).to eq(puzzle_collection.id) }
    end

    it 'refreshes the list after a collection changes' do
      puzzle_collection
      expect(collections.first['name']).to eq(puzzle_collection.name)

      puzzle_collection.update!(name: 'Renamed')
      expect(collections.first['name']).to eq('Renamed')
    end

    it 'refreshes nested puzzles after membership and puzzle changes' do
      puzzle_collection
      expect(collections.first['puzzles']).to be_empty

      membership = puzzle_collection.puzzle_collections_puzzles.create!(puzzle: puzzle)
      expect(collections.first['puzzles'].first['id']).to eq(puzzle.id)

      puzzle.update!(difficulty: :hard9x9)
      expect(collections.first['puzzles'].first['difficulty']).to eq('hard9x9')

      membership.destroy!
      expect(collections.first['puzzles']).to be_empty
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
