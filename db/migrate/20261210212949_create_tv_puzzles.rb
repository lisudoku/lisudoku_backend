class CreateTvPuzzles < ActiveRecord::Migration[8.1]
  def change
    create_table :tv_puzzles do |t|
      t.string :tv_id, null: false
      t.jsonb :payload, null: false, default: {}
      t.timestamps
      t.index :tv_id, unique: true
      t.index :updated_at
    end
  end
end
