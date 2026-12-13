class CreateTvViewers < ActiveRecord::Migration[8.1]
  def change
    create_table :tv_viewers do |t|
      t.string :user_id, null: false
      t.timestamps
      t.index :user_id, unique: true
      t.index :updated_at
    end
  end
end
