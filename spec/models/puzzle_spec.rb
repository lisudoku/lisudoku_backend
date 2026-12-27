require 'rails_helper'

describe Puzzle, type: :model do
  describe 'uniqueness validation' do
    let!(:existing_puzzle) { create(:puzzle) }

    it 'rejects a puzzle with the same variant and constraints' do
      duplicate = build(:puzzle, public_id: '654321')

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:base].join).to include('identical puzzle already exists')
      expect(duplicate.errors[:base].join).to include(existing_puzzle.public_id)
    end

    it 'allows a puzzle with different constraints' do
      puzzle = build(
        :puzzle,
        public_id: '654321',
        constraints: {
          'grid_size' => 4,
          'fixed_numbers' => [
            { 'position' => { 'row' => 0, 'col' => 0 }, 'value' => 2 },
          ],
        },
      )

      expect(puzzle).to be_valid
    end

    it 'allows the same constraints for a different variant' do
      puzzle = build(:puzzle, public_id: '654321', variant: Puzzle.variants[:diagonal])

      expect(puzzle).to be_valid
    end

    it 'does not block updating an existing puzzle' do
      existing_puzzle.difficulty = Puzzle.difficulties[:hard6x6]

      expect(existing_puzzle).to be_valid
    end
  end
end
