class TvPuzzle < ApplicationRecord
  validates :tv_id, presence: true, uniqueness: true
end
