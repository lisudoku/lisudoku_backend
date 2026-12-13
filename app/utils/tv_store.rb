module TvStore
  # TV puzzles
  # ==========

  def tv_update_puzzle(tv_puzzle)
    TvPuzzle.upsert(
      {
        tv_id: tv_puzzle[:tv_id] || tv_puzzle['tv_id'],
        payload: tv_puzzle,
      },
      unique_by: :tv_id,
      update_only: [:payload]
    )
  end

  def tv_get_puzzle(tv_id)
    TvPuzzle.find_by(tv_id: tv_id)&.payload
  end

  def tv_get_puzzles
    TvPuzzle.order(:created_at).pluck(:payload)
  end

  def tv_expired_puzzle_ids(older_than)
    TvPuzzle.where(updated_at: ...older_than).pluck(:tv_id)
  end

  def tv_remove_puzzles(tv_puzzle_ids)
    TvPuzzle.where(tv_id: tv_puzzle_ids).delete_all
  end

  def tv_puzzles_count
    TvPuzzle.count
  end

  # TV viewers
  # ==========

  def tv_viewer_count
    TvViewer.count
  end

  def tv_touch_viewer(user_id)
    TvViewer.upsert(
      { user_id: user_id, updated_at: Time.current },
      unique_by: :user_id,
    )
  end

  def tv_expired_viewer_user_ids(older_than)
    TvViewer.where(updated_at: ...older_than).pluck(:user_id)
  end

  def tv_remove_viewers(tv_viewer_user_ids)
    TvViewer.where(user_id: tv_viewer_user_ids).delete_all
  end
end
