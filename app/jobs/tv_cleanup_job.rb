class TvCleanupJob < ApplicationJob
  include TvStore

  def perform
    clean_tv_puzzles
    clean_tv_viewers
  end

  def clean_tv_puzzles
    expired_tv_puzzle_ids = tv_expired_puzzle_ids(1.minute.ago)

    return if expired_tv_puzzle_ids.blank?

    puts "Expired tv puzzles: #{expired_tv_puzzle_ids}"

    tv_remove_puzzles(expired_tv_puzzle_ids)

    puzzle_remove_message = {
      type: TvChannel::MESSAGE_TYPES[:puzzle_remove],
      data: expired_tv_puzzle_ids,
    }
    ActionCable.server.broadcast(TvChannel::CHANNEL_NAME, puzzle_remove_message)
  end

  def clean_tv_viewers
    expired_tv_viewer_user_ids = tv_expired_viewer_user_ids(5.minutes.ago)

    return if expired_tv_viewer_user_ids.blank?

    puts "Expired tv viewers: #{expired_tv_viewer_user_ids}"

    tv_remove_viewers(expired_tv_viewer_user_ids)

    viewer_count_update_message = {
      type: TvChannel::MESSAGE_TYPES[:viewer_count_update],
      data: tv_viewer_count,
    }
    ActionCable.server.broadcast(TvChannel::CHANNEL_NAME, viewer_count_update_message)
  end
end
